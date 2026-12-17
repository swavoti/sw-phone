package co.za.swavoti.phone

import android.Manifest
import android.app.role.RoleManager
import android.content.ComponentName
import android.content.Context
import android.content.pm.PackageManager
import android.database.ContentObserver
import android.opengl.EGL14
import android.opengl.EGLConfig
import android.opengl.GLES20
import android.os.Handler
import android.os.Looper
import android.provider.CallLog
import android.media.AudioManager
import android.media.ToneGenerator
import android.telephony.TelephonyManager
import android.net.Uri
import android.os.Bundle
import android.provider.Settings
import android.telecom.CallAudioState
import android.telecom.PhoneAccountHandle
import android.telecom.TelecomManager
import android.telecom.VideoProfile
import co.za.swavoti.phone.telecom.BlockingPrefs
import co.za.swavoti.phone.telecom.CallNotifications
import co.za.swavoti.phone.telecom.CallLogSource
import co.za.swavoti.phone.telecom.CallManager
import co.za.swavoti.phone.telecom.ContactsSource
import co.za.swavoti.phone.telecom.MissedCallNotifier
import co.za.swavoti.phone.telecom.NumberDisplay
import co.za.swavoti.phone.telecom.RecorderCompanion
import co.za.swavoti.phone.telecom.VideoCalls
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMethodCodec

/**
 * Platform channels between Flutter and Telecom. One instance per Flutter engine
 * (main UI engine and the pre-warmed in-call engine).
 *
 * Mirrors `lib/core/telecom/telecom_bridge.dart`; keep method names in sync.
 */
class CallBridge(private val context: Context, messenger: BinaryMessenger, private val engineName: String = "main") :
    MethodChannel.MethodCallHandler, EventChannel.StreamHandler {

    private val methods = MethodChannel(messenger, METHOD_CHANNEL)

    // Big reads answer from a background task queue: a result sent from the main thread is
    // encoded there, and a large contact list froze both engines for seconds.
    private val data = MethodChannel(messenger, DATA_CHANNEL, StandardMethodCodec.INSTANCE, messenger.makeBackgroundTaskQueue())
    // The call log on a queue of its own: behind the contacts read (seconds with many contacts),
    // Recents opened blank; until beta 7 each read had its own thread.
    private val callLogData = MethodChannel(messenger, CALL_LOG_CHANNEL, StandardMethodCodec.INSTANCE, messenger.makeBackgroundTaskQueue())
    private val diagnostics = LagDiagnostics.attach(context, messenger, engineName)
    private val events = EventChannel(messenger, EVENT_CHANNEL)
    private var listener: (() -> Unit)? = null
    /** Only touched on [tones], one thread so key tones keep their order. */
    private var toneGenerator: ToneGenerator? = null
    private val tones = java.util.concurrent.Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())

    private val callLogObserver = object : ContentObserver(main) {
        override fun onChange(selfChange: Boolean) {
            val marked = seenMark
            if (marked == null || android.os.SystemClock.uptimeMillis() > marked.second) {
                return methods.invokeMethod("onCallLogChanged", null)
            }
            // Maybe only our own "seen" mark, which Recents doesn't show: re-reading the whole log for
            // it took seconds on some phones. A call logged or deleted meanwhile changes the shape.
            Thread {
                val changed = runCatching { CallLogSource.shape(context) != marked.first }.getOrDefault(true)
                if (changed) main.post { seenMark = null; methods.invokeMethod("onCallLogChanged", null) }
            }.start()
        }
    }

    /** The log's shape just after [CallLogSource.markMissedRead] marked calls seen, and until when it counts. */
    @Volatile private var seenMark: Pair<Pair<Long, Int>, Long>? = null
    private var watchingCallLog = false

    /** Set by [MainActivity], which owns the activity result for the role request. */
    var roleRequester: ((String, MethodChannel.Result) -> Unit)? = null

    /** Set by [MainActivity]: opens the photo picker; the result is JPEG bytes or null. */
    var photoPicker: ((Int, MethodChannel.Result) -> Unit)? = null
    var photoTaker: ((MethodChannel.Result) -> Unit)? = null

    /** Set by [MainActivity]: picks a .vcf file; the result is its text or null. */
    var vcfPicker: ((MethodChannel.Result) -> Unit)? = null

    /** Set by [MainActivity] on Android 13+: shows or hides the icon on later launch splashes. */
    var splashIcon: ((Boolean) -> Unit)? = null

    /** Set by [MainActivity]: exports (true) or imports (false) the settings file; see [SettingsBackup]. */
    var settingsBackup: ((Boolean, MethodChannel.Result) -> Unit)? = null

    /** Set by [MainActivity]: picks the backup folder; the result is [AutoBackup.status] or null. */
    var backupFolderChooser: ((MethodChannel.Result) -> Unit)? = null

    /** Set by [MainActivity]: the system ringtone picker; the result is the picked URI, "" for Default, null if cancelled. */
    var ringtonePicker: ((String?, MethodChannel.Result) -> Unit)? = null

    /** Set by [MainActivity]: the unlock prompt ([AppLock.authenticate]) with this title. */
    var authenticator: ((String, MethodChannel.Result) -> Unit)? = null

    /** Set by [MainActivity]: hides the app from the recents thumbnail while App lock is on. */
    var secureSetter: ((Boolean) -> Unit)? = null

    /** A `tel:` number the app was opened with, handed to Flutter once. */
    var pendingDialNumber: String? = null

    /** Opened from the missed-call notification; handed to Flutter once. */
    var pendingOpenRecents = false

    /** From the Contacts icon or another app's contact intent; see MainActivity.contactActionFrom. */
    var pendingContactAction: Map<String, String?>? = null

    init {
        co.za.swavoti.phone.telecom.NumberKey.attach(context)
        methods.setMethodCallHandler(this)
        data.setMethodCallHandler { call, result -> readData(call, result) }
        callLogData.setMethodCallHandler { call, result -> readData(call, result) }
        events.setStreamHandler(this)
        watchCallLog()
        if (engineName == "main") NumberDisplay.preload(context.applicationContext)
    }

    fun dispose() {
        diagnostics.setMethodCallHandler(null)
        LagDiagnostics.foreground(engineName, false)
        onCancel(null)
        tones.execute {
            toneGenerator?.release()
            toneGenerator = null
        }
        tones.shutdown()
        if (watchingCallLog) context.contentResolver.unregisterContentObserver(callLogObserver)
        methods.setMethodCallHandler(null)
        data.setMethodCallHandler(null)
        callLogData.setMethodCallHandler(null)
        events.setStreamHandler(null)
    }

    /** The call log needs READ_CALL_LOG, which comes with the dialer role: watch it once that's granted. */
    private fun watchCallLog() {
        if (watchingCallLog) return
        if (context.checkSelfPermission(Manifest.permission.READ_CALL_LOG) != PackageManager.PERMISSION_GRANTED) return
        try {
            context.contentResolver.registerContentObserver(CallLog.Calls.CONTENT_URI, true, callLogObserver)
        } catch (e: SecurityException) {
            // A cloned copy of the app (OPPO/vivo "App clone", user 999) has no call log provider;
            // reads there fail as NO_PERMISSION and Calls shows no access.
            return
        }
        watchingCallLog = true
        // VoIP apps write their calls here; it may not notify the main URI.
        if (android.os.Build.VERSION.SDK_INT >= 37) {
            runCatching {
                context.contentResolver.registerContentObserver(CallLog.Calls.CONTENT_VOIP_URI, true, callLogObserver)
            }
        }
    }

    fun sendDialNumber(number: String) = methods.invokeMethod("onDialIntent", number)

    fun sendOpenRecents() = methods.invokeMethod("onOpenRecents", null)

    fun sendContactAction(action: Map<String, String?>) = methods.invokeMethod("onContactAction", action)

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val diagnosticStart = android.os.SystemClock.uptimeMillis()
        LagDiagnostics.operation(engineName, call.method)
        try {
            dispatch(call, result)
        } finally {
            LagDiagnostics.operation(engineName, call.method, android.os.SystemClock.uptimeMillis() - diagnosticStart)
        }
    }

    private fun dispatch(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "isDefaultDialer" -> result.success(isDefaultDialer())
            "getDynamicSeedColor" -> result.success(
                if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.S) {
                    context.getColor(android.R.color.system_accent1_500)
                } else {
                    null
                },
            )
            "requestDefaultDialer" -> requestRole(RoleManager.ROLE_DIALER, result)
            // Android only lets the call-screening role holder screen calls, even for the default dialer.
            "requestScreeningRole" -> requestRole(RoleManager.ROLE_CALL_SCREENING, result)
            "hasScreeningRole" -> result.success(
                context.getSystemService(RoleManager::class.java).isRoleHeld(RoleManager.ROLE_CALL_SCREENING),
            )
            "consumeDialNumber" -> result.success(pendingDialNumber).also { pendingDialNumber = null }
            "consumeOpenRecents" -> result.success(pendingOpenRecents).also { pendingOpenRecents = false }
            "consumeContactAction" -> result.success(pendingContactAction).also { pendingContactAction = null }
            "deleteCalls" -> {
                val ids = call.argument<List<Number>>("ids").orEmpty().map(Number::toLong)
                inBackground(result) { CallLogSource.delete(context, ids) }
            }
            "markMissedRead" -> inBackground(result) {
                // Set before marking: the change it fires can arrive before the update returns.
                seenMark = CallLogSource.shape(context) to android.os.SystemClock.uptimeMillis() + 2_000
                if (CallLogSource.markMissedRead(context) == 0) seenMark = null
                MissedCallNotifier.cancel(context)
            }
            "getPhotos" -> inBackground(result) {
                // Its own thread: behind the contacts or call-log read (seconds), avatars waited for it.
                ContactsSource.photos(context, call.argument<List<Number>>("ids").orEmpty().map { it.toLong() })
            }
            "getState" -> result.success(CallManager.snapshot())
            "placeCall" -> placeCall(
                call.argument<String>("number"), call.argument<String>("simId"), call.argument<Boolean>("voicemail") == true,
                call.argument<Boolean>("video") == true, result,
            )
            "callBack" -> {
                if (context.checkSelfPermission(Manifest.permission.CALL_PHONE) != PackageManager.PERMISSION_GRANTED) {
                    result.error("NO_PERMISSION", "CALL_PHONE not granted", null)
                } else {
                    CallLogSource.callBack(context, call.argument<Number>("id")!!.toLong())
                    result.success(null)
                }
            }
            "getAppIcon" -> inBackground(result) { ContactExtras.appIcon(context, call.argument<String>("package")!!) }
            // Telecom's binder can stall for seconds on realme: an ANR on the main thread.
            "getSims" -> inBackground(result) { sims() }
            "showInCallScreen" -> {
                context.getSystemService(TelecomManager::class.java).showInCallScreen(false)
                result.success(null)
            }
            "getMessagingApps" -> inBackground(result) { ContactExtras.messagingApps(context, call.argument<String>("contactId")!!) }
            "getVideoApps" -> inBackground(result) { ContactExtras.videoApps(context, call.argument<String>("contactId")!!) }
            "getChatAppsForNumber" -> inBackground(result) { ContactExtras.chatAppsForNumber(context, call.argument<String>("number")!!) }
            "openChatByNumber" -> {
                runCatching {
                    ContactExtras.openChatByNumber(context, call.argument<String>("number")!!, call.argument<String>("pkg")!!) { opened ->
                        result.success(opened)
                    }
                }.onFailure { result.error("NO_APP", it.message, null) }
            }
            "openContactData" -> {
                runCatching {
                    ContactExtras.openData(
                        context, call.argument<String>("contactId"), call.argument<Number>("dataId")?.toLong(),
                        call.argument<String>("mimeType")!!,
                    ) { opened -> result.success(opened) }
                }.onFailure { result.error("NO_APP", it.message, null) }
            }
            "getRawContacts" -> inBackground(result) { ContactExtras.rawContacts(context, call.argument<String>("contactId")!!) }
            "getContactAccounts" -> inBackground(result) { ContactExtras.contactAccounts(context) }
            "createLocalContact" -> inBackground(result) { ContactExtras.createLocalContact(context) }
            "mergeContacts" -> inBackground(result) {
                ContactExtras.merge(
                    context,
                    call.argument<List<String>>("contactIds").orEmpty(),
                    call.argument<String>("nameContactId"),
                    call.argument<List<String>>("removeNumbers").orEmpty(),
                )
            }
            "unlinkRawContacts" -> inBackground(result) {
                ContactExtras.unlink(
                    context,
                    call.argument<String>("contactId")!!,
                    call.argument<List<Number>>("rawIds").orEmpty().map(Number::toLong),
                )
            }
            "getRingtone" -> inBackground(result) { ContactExtras.ringtone(context, call.argument<String>("contactId")!!) }
            "setDefaultNumber" -> inBackground(result) {
                ContactsSource.setDefaultNumber(context, call.argument<String>("contactId")!!, call.argument<String>("number"))
            }
            "getRingtoneTitle" -> inBackground(result) {
                ContactExtras.ringtoneTitle(context, call.argument<String>("contactId")!!)
            }
            "describeNumbers" -> inBackground(result) {
                call.argument<List<String>>("numbers").orEmpty().map { n ->
                    NumberDisplay.of(context, n).let { mapOf("formatted" to it?.formatted, "location" to it?.location) }
                }
            }
            "numberHome" -> result.success(
                co.za.swavoti.phone.telecom.NumberKey.home()?.let { mapOf("code" to it.code, "trunk" to it.trunk) },
            )
            "newClipboardText" -> result.success(newClipboardText())
            "formatAsYouType" -> result.success(NumberDisplay.asYouType(context, call.argument<String>("number").orEmpty()))
            "setRingtone" -> inBackground(result) {
                ContactExtras.setRingtone(context, call.argument<String>("contactId")!!, call.argument<String>("uri"))
            }
            "pickRingtone" -> ringtonePicker?.invoke(call.argument<String>("current"), result)
                ?: result.error("NO_ACTIVITY", "Ringtones can only be picked from the main screen", null)
            "pickVcf" -> vcfPicker?.invoke(result)
            "appLockAvailable" -> result.success(AppLock.available(context))
            "authenticate" -> authenticator?.invoke(call.argument<String>("title")!!, result) ?: result.success(false)
            "setSecure" -> {
                secureSetter?.invoke(call.argument<Boolean>("on") == true)
                result.success(null)
            }
            "expectingReturn" -> result.success(AppLock.expectReturn)
            "vaultRead" -> inBackground(result) { co.za.swavoti.phone.telecom.Vault.read(context) }
            "vaultAdd" -> inBackground(result) {
                co.za.swavoti.phone.telecom.Vault.add(
                    context, call.argument<String>("name").orEmpty(), call.argument<List<String>>("numbers").orEmpty(),
                    call.argument<String>("vcard")!!,
                )
            }
            "vaultRemove" -> inBackground(result) {
                co.za.swavoti.phone.telecom.Vault.remove(
                    context, call.argument<String>("id")!!, call.argument<Boolean>("restoreCalls") == true,
                )
            }
                ?: result.error("NO_ACTIVITY", "Files can only be picked from the main screen", null)
            "exportSettings", "importSettings" -> settingsBackup?.invoke(call.method == "exportSettings", result)
                ?: result.error("NO_ACTIVITY", "Files can only be picked from the main screen", null)
            "chooseBackupFolder" -> backupFolderChooser?.invoke(result)
                ?: result.error("NO_ACTIVITY", "Folders can only be picked from the main screen", null)
            "getBackupStatus" -> result.success(AutoBackup.status(context))
            "setAutoBackup" -> {
                AutoBackup.setInterval(context, call.argument<Int>("hours") ?: 0)
                AutoBackup.runIfDue(context)
                result.success(AutoBackup.status(context))
            }
            "pickPhoto" -> photoPicker?.invoke(call.argument<Int>("max") ?: 720, result)
                ?: result.error("NO_ACTIVITY", "Photos can only be picked from the main screen", null)
            "takePhoto" -> photoTaker?.invoke(result)
                ?: result.error("NO_ACTIVITY", "Photos can only be picked from the main screen", null)
            "getQuickReplies" -> result.success(co.za.swavoti.phone.telecom.QuickReplies.read(context))
            "setQuickReplies" -> {
                co.za.swavoti.phone.telecom.QuickReplies.write(context, call.argument<List<String>>("replies").orEmpty())
                result.success(null)
            }
            "getCallHealth" -> inBackground(result) { callHealth() }
            "effectsDefault" -> inBackground(result) { effectsDefault() }
            "setSplashIcon" -> {
                call.argument<Boolean>("show")?.let { splashIcon?.invoke(it) }
                result.success(splashIcon != null)
            }
            // The font picked in ColorOS / realme UI's Display settings ("OPPO Sans", "OPPO Serif"),
            // null elsewhere or if Android won't let us read it.
            "systemFontName" -> result.success(
                runCatching { Settings.System.getString(context.contentResolver, "current_typeface_name") }
                    .onFailure { android.util.Log.w("CallBridge", "current_typeface_name: $it") }
                    .getOrNull(),
            )
            "openSystemSettings" -> openSystemSettings(call.argument<String>("page"), result)
            "getBlocking" -> BlockingPrefs.read(context).let {
                result.success(
                    mapOf(
                        "blockHidden" to it.blockHidden,
                        "blockNonContacts" to it.blockNonContacts,
                        "prefixes" to it.prefixes.sorted(),
                        "allowed" to it.allowed.sorted(),
                    ),
                )
            }
            "setBlocking" -> {
                BlockingPrefs.write(
                    context,
                    co.za.swavoti.phone.telecom.BlockingSettings(
                        blockHidden = call.argument<Boolean>("blockHidden") == true,
                        blockNonContacts = call.argument<Boolean>("blockNonContacts") == true,
                        prefixes = call.argument<List<String>>("prefixes").orEmpty().toSet(),
                        allowed = call.argument<List<String>>("allowed").orEmpty().toSet(),
                    ),
                )
                result.success(null)
            }
            "signingCertHashes" -> result.success(signingCertHashes())
            "installerPackage" -> result.success(installerPackage())
            "getAppLanguage" -> result.success(AppLanguage.get(context))
            "setAppLanguage" -> {
                AppLanguage.set(context, call.argument<String>("tag")!!)
                result.success(null)
            }
            "getRecorder" -> inBackground(result) { RecorderCompanion.status(context) }
            "toggleRecording" -> result.success(RecorderCompanion.toggle(context))
            // Each of these waits on the companion's process (listing opens every file for its length).
            "listRecordings" -> inBackground(result) { RecorderCompanion.list(context) }
            "deleteRecording" -> inBackground(result) { RecorderCompanion.delete(context, call.argument<String>("name")).let { null } }
            "deleteAllRecordings" -> inBackground(result) { RecorderCompanion.deleteAll(context).let { null } }
            "starRecording" -> inBackground(result) {
                RecorderCompanion.star(context, call.argument("name"), call.argument<Boolean>("starred") == true).let { null }
            }
            "renameRecording" -> inBackground(result) {
                RecorderCompanion.rename(context, call.argument("name"), call.argument("title")).let { null }
            }
            "exportRecording" -> inBackground(result) {
                RecorderCompanion.export(context, call.argument("name"), call.argument("displayName"))
            }
            "getRecorderSettings" -> inBackground(result) { RecorderCompanion.settings(context) }
            "setRecorderSetting" -> inBackground(result) {
                RecorderCompanion.setSetting(context, call.argument("key"), call.argument<Any>("value")).let { null }
            }
            "openRecording" -> inBackground(result) { RecorderCompanion.open(context, call.argument<String>("name"), share = false) }
            "shareRecording" -> inBackground(result) {
                RecorderCompanion.open(context, call.argument<List<String>>("names")?.joinToString("|"), share = true)
            }
            "openRecorderSetup" -> result.success(RecorderCompanion.openSetup(context))
            "getCallSettings" -> result.success(co.za.swavoti.phone.telecom.CallPrefs.read(context))
            "setCallSetting" -> {
                co.za.swavoti.phone.telecom.CallPrefs.write(context, call.argument<String>("key")!!, call.argument<Any>("value"))
                result.success(null)
            }
            "openDialer" -> {
                // "Add call": the keypad places the next call and Telecom holds the current one.
                // An empty tel: lands on Calls with the keypad up, whichever tab was open.
                context.startActivity(
                    android.content.Intent(android.content.Intent.ACTION_DIAL, Uri.parse("tel:"), context, MainActivity::class.java)
                        .addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK),
                )
                result.success(null)
            }
            // Video: hands the number to Google Meet; the phone call keeps going.
            "canMeetCall" -> result.success(meetIntent("0").resolveActivity(context.packageManager) != null)
            "meetCall" -> {
                val number = call.argument<String>("number").orEmpty()
                result.success(runCatching { context.startActivity(meetIntent(number)) }.isSuccess)
            }
            "sendSms" -> {
                val number = call.argument<String>("number").orEmpty()
                val intent = android.content.Intent(android.content.Intent.ACTION_SENDTO, Uri.fromParts("smsto", number, null))
                    .addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
                call.argument<String>("body")?.let { intent.putExtra("sms_body", it) }
                runCatching { context.startActivity(intent) }
                    .onSuccess { result.success(null) }
                    // A fixed message: errors can reach Crashlytics, and the intent names the number.
                    .onFailure { result.error("NO_SMS_APP", "No app handles SENDTO", null) }
            }
            "playTone" -> {
                // Off the main thread: the settings reads and ToneGenerator are binder calls, and the
                // main thread is Flutter's UI thread, so they held up the next key press.
                call.argument<String>("digit")?.firstOrNull()?.let { digit -> tones.execute { playTone(digit) } }
                result.success(null)
            }
            "stopTone" -> {
                tones.execute { toneGenerator?.stopTone() }
                result.success(null)
            }
            "handleSpecialCode" -> result.success(handleSpecialCode(call.argument<String>("code")!!))
            "setMuted" -> {
                CallManager.service?.setMuted(call.argument<Boolean>("muted") == true)
                result.success(null)
            }
            "setAudioRoute" -> {
                // Earpiece means "off speaker": a plugged-in headset wins, as the island's toggle does.
                val route = call.argument<String>("route")?.let(CallManager::routeValue)
                    ?.let { if (it == CallAudioState.ROUTE_EARPIECE) CallAudioState.ROUTE_WIRED_OR_EARPIECE else it }
                @Suppress("DEPRECATION")
                if (route != null) CallManager.service?.setAudioRoute(route)
                result.success(null)
            }
            "setBluetoothDevice" -> {
                val service = CallManager.service
                @Suppress("DEPRECATION")
                service?.callAudioState?.supportedBluetoothDevices
                    ?.firstOrNull { it.address == call.argument<String>("id") }
                    ?.let(service::requestBluetoothAudio)
                result.success(null)
            }
            else -> withCall(call, result)
        }
    }

    /** Methods that act on a single call identified by `id`. */
    private fun withCall(call: MethodCall, result: MethodChannel.Result) {
        val target = call.argument<String>("id")?.let(CallManager::get)
            ?: return result.error("NO_CALL", "Unknown call id", null)
        when (call.method) {
            "answer" -> target.answer(
                if (call.argument<Boolean>("video") == true) VideoProfile.STATE_BIDIRECTIONAL else VideoProfile.STATE_AUDIO_ONLY,
            )
            "videoTextures" -> return result.success(VideoCalls.textures(context, target))
            "videoRequest" -> VideoCalls.request(context, target, call.argument<String>("state") ?: "audio")
            "videoRespond" -> VideoCalls.respond(context, target, call.argument<Boolean>("accept") == true)
            "flipCamera" -> VideoCalls.flipCamera(context, target)
            "reject" -> target.reject(false, null)
            "hangUp" -> target.disconnect()
            "hold" -> target.hold()
            "unhold" -> target.unhold()
            "playDtmf" -> call.argument<String>("digit")?.firstOrNull()?.let(target::playDtmfTone)
            "stopDtmf" -> target.stopDtmfTone()
            "merge" -> target.conferenceableCalls.firstOrNull()?.let(target::conference)
                ?: target.mergeConference()
            "swap" -> target.swapConference()
            // Telecom is waiting in STATE_SELECT_PHONE_ACCOUNT: a call started outside the app
            // (another app, a car kit, the missed-call notification) on dual SIM with no default.
            "selectSim" -> call.argument<String>("simId")?.let(::simHandle)?.let { target.phoneAccountSelected(it, false) }
                ?: return result.error("NO_SIM", "Unknown SIM", null)
            else -> return result.notImplemented()
        }
        result.success(null)
    }

    /** Runs on the data channel's background task queue; answers from that thread. */
    private fun readData(call: MethodCall, result: MethodChannel.Result) {
        // The provider's own time, without the wait in this queue or the trip to Dart: lag reports
        // showed call-log loads of 3-7 s and couldn't say which part was slow.
        val start = android.os.SystemClock.uptimeMillis()
        val outcome = runCatching {
            when (call.method) {
                "getCallLog" -> {
                    main.post { watchCallLog() }
                    CallLogSource.query(context)
                }
                "getContacts" -> ContactsSource.query(context)
                "lookupContacts" -> ContactsSource.lookup(context, call.argument<String>("number").orEmpty())
                else -> return result.notImplemented()
            }
        }
        val query = when (call.method) {
            "getCallLog" -> "call_log_query"
            "lookupContacts" -> "caller_query"
            else -> "contacts_query"
        }
        LagDiagnostics.operation(engineName, query, android.os.SystemClock.uptimeMillis() - start)
        outcome.fold(
            onSuccess = { result.success(it) },
            onFailure = {
                android.util.Log.w("CallBridge", "Data read failed", it)
                // The frames say which query a provider refused (retrace them with the R8 mapping).
                if (it is SecurityException) result.error("NO_PERMISSION", it.message, it.stackTrace.take(8).joinToString("\n"))
                else result.error("FAILED", it.message, null)
            },
        )
    }

    /** Runs [work] off the main thread; a missing call-log permission becomes a NO_PERMISSION error. */
    private fun inBackground(result: MethodChannel.Result, work: () -> Any?) {
        Thread {
            val outcome = runCatching(work)
            main.post {
                outcome.fold(
                    onSuccess = { result.success(if (it is Unit) null else it) },
                    onFailure = {
                        android.util.Log.w("CallBridge", "Background call failed", it)
                        if (it is SecurityException) result.error("NO_PERMISSION", it.message, null)
                        else result.error("FAILED", it.message, null)
                    },
                )
            }
        }.start()
    }

    private fun requestRole(role: String, result: MethodChannel.Result) = roleRequester?.invoke(role, result)
        ?: result.error("NO_ACTIVITY", "Roles can only be requested from the main screen", null)

    /**
     * The visual effects level this phone starts on, with what decided it and the raw chip strings
     * (logged to Crashlytics). Runs off the main thread: the GPU probe can take a moment.
     */
    private fun effectsDefault(): Map<String, Any?> {
        val activities = context.getSystemService(android.app.ActivityManager::class.java)
        val memory = android.app.ActivityManager.MemoryInfo().also(activities::getMemoryInfo)
        val soc = if (android.os.Build.VERSION.SDK_INT >= 31) {
            "${android.os.Build.SOC_MANUFACTURER} ${android.os.Build.SOC_MODEL}"
        } else null
        val platform = systemProperty("ro.board.platform")
        val hardware = android.os.Build.HARDWARE
        var gpu: String? = null
        val pick = DeviceTier.ram(memory.totalMem, activities.isLowRamDevice)
            ?: DeviceTier.chip(soc, platform, hardware)
            ?: DeviceTier.gpu(glRenderer().also { gpu = it })
            ?: DeviceTier.ramFallback(memory.totalMem)
        return mapOf(
            "tier" to pick.tier, "source" to pick.source, "soc" to soc,
            "platform" to platform, "hardware" to hardware, "gpu" to gpu,
        )
    }

    private fun systemProperty(key: String): String? = runCatching {
        Class.forName("android.os.SystemProperties").getMethod("get", String::class.java)
            .invoke(null, key) as String
    }.getOrNull()?.takeIf { it.isNotBlank() }

    /** The GL renderer ("Mali-G57 MC2"), probed once per phone and OS build and kept. */
    private fun glRenderer(): String? = synchronized(CallBridge) {
        val prefs = context.getSharedPreferences("device_tier", Context.MODE_PRIVATE)
        val fingerprint = android.os.Build.FINGERPRINT
        if (prefs.getString("fingerprint", null) == fingerprint) return prefs.getString("gpu", null)
        val renderer = runCatching { probeRenderer() }.getOrNull()
        prefs.edit().putString("fingerprint", fingerprint).putString("gpu", renderer).apply()
        renderer
    }

    /** A 1×1 offscreen GLES context, just long enough to ask its name. */
    private fun probeRenderer(): String? {
        val display = EGL14.eglGetDisplay(EGL14.EGL_DEFAULT_DISPLAY)
        if (display == EGL14.EGL_NO_DISPLAY || !EGL14.eglInitialize(display, IntArray(2), 0, IntArray(2), 1)) return null
        val configs = arrayOfNulls<EGLConfig>(1)
        val count = IntArray(1)
        val wanted = intArrayOf(
            EGL14.EGL_RENDERABLE_TYPE, EGL14.EGL_OPENGL_ES2_BIT, EGL14.EGL_SURFACE_TYPE, EGL14.EGL_PBUFFER_BIT, EGL14.EGL_NONE,
        )
        if (!EGL14.eglChooseConfig(display, wanted, 0, configs, 0, 1, count, 0) || count[0] == 0) return null
        val config = configs[0]
        val gl = EGL14.eglCreateContext(
            display, config, EGL14.EGL_NO_CONTEXT, intArrayOf(EGL14.EGL_CONTEXT_CLIENT_VERSION, 2, EGL14.EGL_NONE), 0,
        )
        val surface = EGL14.eglCreatePbufferSurface(display, config, intArrayOf(EGL14.EGL_WIDTH, 1, EGL14.EGL_HEIGHT, 1, EGL14.EGL_NONE), 0)
        return try {
            if (gl == EGL14.EGL_NO_CONTEXT || surface == EGL14.EGL_NO_SURFACE) null
            else if (!EGL14.eglMakeCurrent(display, surface, surface, gl)) null
            else GLES20.glGetString(GLES20.GL_RENDERER)
        } finally {
            EGL14.eglMakeCurrent(display, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT)
            if (surface != EGL14.EGL_NO_SURFACE) EGL14.eglDestroySurface(display, surface)
            if (gl != EGL14.EGL_NO_CONTEXT) EGL14.eglDestroyContext(display, gl)
            // No eglTerminate: the display is shared with Flutter's own GLES renderer in this process.
        }
    }

    /** What incoming calls need to work, plus the app version for Settings › About. */
    private fun callHealth(): Map<String, Any?> {
        val notifications = context.getSystemService(android.app.NotificationManager::class.java)
        val roles = context.getSystemService(RoleManager::class.java)
        val info = context.packageManager.getPackageInfo(context.packageName, 0)
        return mapOf(
            "isDefaultDialer" to isDefaultDialer(),
            "notificationsEnabled" to notifications.areNotificationsEnabled(),
            "fullScreenAllowed" to CallNotifications.fullScreenAllowed(context),
            "ringPopupAllowed" to CallNotifications.ringChannelPopsUp(context),
            "xiaomiPopupsAllowed" to CallNotifications.xiaomiPopupsAllowed(context),
            "screensCalls" to roles.isRoleHeld(RoleManager.ROLE_CALL_SCREENING),
            // VIP calls leave Silent, which Android counts as a Do Not Disturb change.
            "dndAccess" to notifications.isNotificationPolicyAccessGranted,
            "vipRing" to (co.za.swavoti.phone.telecom.CallPrefs.read(context)["vipRing"] == true),
            "version" to info.versionName,
            "build" to info.longVersionCode,
            "sdk" to android.os.Build.VERSION.SDK_INT,
        )
    }

    /** Opens the system screen that fixes a [callHealth] problem, or a web page (`url:` prefix). */
    /**
     * SHA-256 (lowercase hex) of every certificate this copy is signed with or rotated from;
     * official_build.dart checks them. The whole history counts: on Android 17 Play adds a v3.2
     * signer whose new certificate is rotated from our Play app-signing key, which stays in it.
     */
    /**
     * The app store this copy belongs to: the installer of record, which is who updates it, not
     * the app that started the first install (package_info_plus's `installerStore`), which can be
     * another app even when Google Play installed and updates the copy.
     */
    private fun installerPackage(): String? = try {
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            context.packageManager.getInstallSourceInfo(context.packageName)
                .let { it.installingPackageName ?: it.initiatingPackageName }
        } else {
            @Suppress("DEPRECATION")
            context.packageManager.getInstallerPackageName(context.packageName)
        }
    } catch (_: PackageManager.NameNotFoundException) {
        null
    }

    private fun signingCertHashes(): List<String> {
        val info = context.packageManager.getPackageInfo(context.packageName, PackageManager.GET_SIGNING_CERTIFICATES)
        val signing = info.signingInfo ?: return emptyList()
        val certs = if (signing.hasMultipleSigners()) signing.apkContentsSigners else signing.signingCertificateHistory
        return certs.orEmpty().map { cert ->
            java.security.MessageDigest.getInstance("SHA-256").digest(cert.toByteArray())
                .joinToString("") { "%02x".format(it) }
        }
    }

    private fun openSystemSettings(page: String?, result: MethodChannel.Result) {
        val pkg = context.packageName
        val intent = when {
            page == "notifications" -> android.content.Intent(android.provider.Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                .putExtra(android.provider.Settings.EXTRA_APP_PACKAGE, pkg)
            page == "fullScreen" && android.os.Build.VERSION.SDK_INT >= 34 ->
                android.content.Intent(android.provider.Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT, Uri.parse("package:$pkg"))
            // Android 17's per-app switches for calls VoIP apps share with the call log.
            page == "voipCallLog" -> android.content.Intent(android.telecom.TelecomManager.ACTION_CONFIGURE_CALL_LOG_INTEGRATION)
            page == "language" && android.os.Build.VERSION.SDK_INT >= 33 ->
                android.content.Intent(android.provider.Settings.ACTION_APP_LOCALE_SETTINGS, Uri.parse("package:$pkg"))
            page == "language" -> android.content.Intent(android.provider.Settings.ACTION_LOCALE_SETTINGS)
            page == "deviceInfo" -> android.content.Intent(android.provider.Settings.ACTION_DEVICE_INFO_SETTINGS)
            // The phone's own flash notification has no public page on vivo or OPPO: open Settings.
            page == "systemSettings" -> android.content.Intent(android.provider.Settings.ACTION_SETTINGS)
            page == "dndAccess" -> android.content.Intent(android.provider.Settings.ACTION_NOTIFICATION_POLICY_ACCESS_SETTINGS)
            page == "defaultApps" -> android.content.Intent(android.provider.Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS)
            // The SIM provider's call settings (forwarding, waiting, caller ID), from the phone service.
            page == "carrier" -> android.content.Intent(android.telecom.TelecomManager.ACTION_SHOW_CALL_SETTINGS)
            // Android's "Contacts storage": the default account for new contacts (vivo hides it from its menus).
            page == "contactsStorage" -> android.content.Intent("android.provider.action.SET_DEFAULT_ACCOUNT")
            page == "googleContactsSync" -> android.content.Intent("com.google.android.gms.people.sync.CONTACTS_SYNC_SETTINGS")
                .setPackage("com.google.android.gms")
            page != null && page.startsWith("url:") -> android.content.Intent(android.content.Intent.ACTION_VIEW, Uri.parse(page.removePrefix("url:")))
            else -> android.content.Intent(android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$pkg"))
        }.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
        val intents = when (page) {
            "sim" -> simPages()
            // The ringing channel's own page (its Pop on screen switch), else the app's notifications.
            "ringChannel" -> listOf(
                android.content.Intent(android.provider.Settings.ACTION_CHANNEL_NOTIFICATION_SETTINGS)
                    .putExtra(android.provider.Settings.EXTRA_APP_PACKAGE, pkg)
                    .putExtra(android.provider.Settings.EXTRA_CHANNEL_ID, CallNotifications.CHANNEL_INCOMING),
                android.content.Intent(android.provider.Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                    .putExtra(android.provider.Settings.EXTRA_APP_PACKAGE, pkg),
            )
            // Xiaomi's Other permissions page for the app, else the app's info page that links to it.
            "xiaomiPermissions" -> listOf(
                android.content.Intent("miui.intent.action.APP_PERM_EDITOR")
                    .setClassName("com.miui.securitycenter", "com.miui.permcenter.permissions.PermissionsEditorActivity")
                    .putExtra("extra_pkgname", pkg),
                android.content.Intent("miui.intent.action.APP_PERM_EDITOR").putExtra("extra_pkgname", pkg),
                intent,
            )
            else -> listOf(intent)
        }
        val opened = intents.any { runCatching { context.startActivity(it.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)) }.isSuccess }
        // A link (a contact's address, email or website) stays out of the message: errors can reach Crashlytics.
        if (opened) result.success(null) else result.error("NO_ACTIVITY", if (page?.startsWith("url:") == true) "url" else page, null)
    }

    /**
     * Where Android's default SIM for calls is set, most specific first: vivo's own page (Android's
     * SIM action opens its eSIM manager, which refuses other apps), Android 14+'s SIMs page, the
     * SIM list, then network settings.
     */
    private fun simPages(): List<android.content.Intent> = listOfNotNull(
        android.content.Intent("com.android.phone.VivoCallDefaultSimSettings")
            .takeIf { android.os.Build.MANUFACTURER.equals("vivo", ignoreCase = true) },
        android.content.Intent(android.provider.Settings.ACTION_MANAGE_ALL_SIM_PROFILES_SETTINGS)
            .takeIf { android.os.Build.VERSION.SDK_INT >= 34 && !android.os.Build.MANUFACTURER.equals("vivo", ignoreCase = true) },
        android.content.Intent("android.settings.MOBILE_NETWORK_LIST"),
        android.content.Intent(android.provider.Settings.ACTION_WIRELESS_SETTINGS),
    )

    private fun isDefaultDialer(): Boolean =
        context.getSystemService(RoleManager::class.java).isRoleHeld(RoleManager.ROLE_DIALER)

    private fun placeCall(number: String?, simId: String?, voicemail: Boolean, video: Boolean, result: MethodChannel.Result) {
        if (!voicemail && number.isNullOrBlank()) return result.error("NO_NUMBER", "Number is empty", null)
        if (context.checkSelfPermission(Manifest.permission.CALL_PHONE) != PackageManager.PERMISSION_GRANTED) {
            return result.error("NO_PERMISSION", "CALL_PHONE not granted", null)
        }
        val telecom = context.getSystemService(TelecomManager::class.java)
        val extras = Bundle()
        simId?.let(::simHandle)?.let { extras.putParcelable(TelecomManager.EXTRA_PHONE_ACCOUNT_HANDLE, it) }
        // A carrier video call (ViLTE/ViNR): the SIM's network sets it up, the call screen shows it.
        if (video) extras.putInt(TelecomManager.EXTRA_START_CALL_WITH_VIDEO_STATE, VideoProfile.STATE_BIDIRECTIONAL)
        // voicemail: Telecom dials the SIM's voicemail number, or shows its own "no voicemail number" dialog.
        val uri = if (voicemail) Uri.fromParts(android.telecom.PhoneAccount.SCHEME_VOICEMAIL, "", null) else Uri.fromParts("tel", number, null)
        telecom.placeCall(uri, extras)
        result.success(null)
    }

    /** Call-capable SIMs, in slot order. `id` round-trips back to [placeCall] as `simId`. */
    private fun sims(): List<Map<String, Any?>> {
        if (context.checkSelfPermission(Manifest.permission.READ_PHONE_STATE) != PackageManager.PERMISSION_GRANTED) {
            return emptyList()
        }
        val telecom = context.getSystemService(TelecomManager::class.java)
        val default = telecom.getDefaultOutgoingPhoneAccount("tel")
        val sims = telecom.callCapablePhoneAccounts.mapNotNull { handle ->
            // Android 17 on some phones (OnePlus) wants READ_PHONE_NUMBERS here, which we don't hold.
            // shortcut: such a phone lists every call-capable account as a SIM, unlabelled; declare
            // READ_PHONE_NUMBERS if a VoIP account shows up as a SIM button there.
            val account = try {
                telecom.getPhoneAccount(handle) ?: return@mapNotNull null
            } catch (_: SecurityException) {
                null
            }
            // Only real SIM cards; VoIP/SIP calling accounts aren't SIM buttons.
            if (account != null && !account.hasCapabilities(android.telecom.PhoneAccount.CAPABILITY_SIM_SUBSCRIPTION)) {
                return@mapNotNull null
            }
            mapOf(
                "id" to "${handle.componentName.flattenToString()}|${handle.id}",
                "label" to account?.label?.toString(),
                "color" to account?.highlightColor,
                "isDefault" to (handle == default),
                // The SIM's network can make carrier video calls right now (ViLTE/ViNR registered).
                "video" to (account?.hasCapabilities(android.telecom.PhoneAccount.CAPABILITY_VIDEO_CALLING) == true),
            )
        }
        return sims
    }

    private fun simHandle(id: String): PhoneAccountHandle? {
        val component = ComponentName.unflattenFromString(id.substringBefore('|')) ?: return null
        return PhoneAccountHandle(component, id.substringAfter('|'))
    }

    /**
     * The clipboard's text, only the first time each copy is seen (by its timestamp, kept across
     * launches), so Android 12+'s "pasted" toast shows once per copy. Null otherwise, or without focus.
     */
    private fun newClipboardText(): String? = runCatching {
        val clipboard = context.getSystemService(android.content.ClipboardManager::class.java)
        val description = clipboard.primaryClipDescription ?: return null
        if (!description.hasMimeType("text/*")) return null
        val prefs = context.getSharedPreferences("keypad_clipboard", Context.MODE_PRIVATE)
        if (prefs.getLong("seen", 0) == description.timestamp) return null
        prefs.edit().putLong("seen", description.timestamp).apply()
        clipboard.primaryClip?.getItemAt(0)?.text?.toString()
    }.getOrNull()

    /**
     * `*#*#<digits>#*#*` goes to the app that registered it (Android allows this for the default
     * dialer); other codes (`*#06#`) to the system's MMI handling. False when nothing took it.
     */
    private fun handleSpecialCode(code: String): Boolean = runCatching {
        val secret = Regex("""^\*#\*#(\d+)#\*#\*$""").find(code)?.groupValues?.get(1)
        if (secret != null) {
            context.getSystemService(TelephonyManager::class.java).sendDialerSpecialCode(secret)
            true
        } else {
            context.getSystemService(TelecomManager::class.java).handleMmi(code)
        }
    }.onFailure { android.util.Log.w("CallBridge", "Special code not handled", it) }.getOrDefault(false)

    /** Keypad tone, only when the system "Dial pad tones" setting is on and the ringer isn't silenced. */
    private fun playTone(digit: Char) {
        val tone = TONES[digit] ?: return
        val tonesOn = Settings.System.getInt(context.contentResolver, Settings.System.DTMF_TONE_WHEN_DIALING, 1) == 1
        val ringerNormal = context.getSystemService(AudioManager::class.java).ringerMode == AudioManager.RINGER_MODE_NORMAL
        if (!tonesOn || !ringerNormal) return
        val generator = toneGenerator ?: runCatching { ToneGenerator(AudioManager.STREAM_DTMF, TONE_VOLUME) }
            .getOrNull()?.also { toneGenerator = it } ?: return
        generator.startTone(tone, TONE_LENGTH_MS)
    }

    override fun onListen(arguments: Any?, sink: EventChannel.EventSink) {
        val l = { sink.success(CallManager.snapshot()) }
        listener = l
        CallManager.addListener(l)
        l()
    }

    override fun onCancel(arguments: Any?) {
        listener?.let(CallManager::removeListener)
        listener = null
    }

    companion object {
        const val METHOD_CHANNEL = "co.za.swavoti.phone/telecom"
        const val DATA_CHANNEL = "co.za.swavoti.phone/data"
        const val CALL_LOG_CHANNEL = "co.za.swavoti.phone/call_log"
        const val EVENT_CHANNEL = "co.za.swavoti.phone/call_state"
        private const val TONE_VOLUME = 80
        private const val TONE_LENGTH_MS = 150

        private val TONES = mapOf(
            '0' to ToneGenerator.TONE_DTMF_0, '1' to ToneGenerator.TONE_DTMF_1,
            '2' to ToneGenerator.TONE_DTMF_2, '3' to ToneGenerator.TONE_DTMF_3,
            '4' to ToneGenerator.TONE_DTMF_4, '5' to ToneGenerator.TONE_DTMF_5,
            '6' to ToneGenerator.TONE_DTMF_6, '7' to ToneGenerator.TONE_DTMF_7,
            '8' to ToneGenerator.TONE_DTMF_8, '9' to ToneGenerator.TONE_DTMF_9,
            '*' to ToneGenerator.TONE_DTMF_S, '#' to ToneGenerator.TONE_DTMF_P,
        )
    }

    private fun meetIntent(number: String) =
        android.content.Intent("com.google.android.apps.tachyon.action.CALL", Uri.fromParts("tel", number, null))
            .setPackage("com.google.android.apps.tachyon")
            .addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
}
