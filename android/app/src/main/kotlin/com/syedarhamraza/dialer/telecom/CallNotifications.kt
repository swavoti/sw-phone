package com.syedarhamraza.dialer.telecom

import android.app.KeyguardManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Person
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.BitmapShader
import android.graphics.Canvas
import android.graphics.Matrix
import android.graphics.Paint
import android.graphics.Shader
import android.graphics.Color
import android.graphics.drawable.Icon
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.PowerManager
import android.os.SystemClock
import android.provider.ContactsContract
import android.telecom.Call
import android.telecom.CallAudioState
import android.text.SpannableString
import android.text.style.ForegroundColorSpan
import com.syedarhamraza.dialer.AppLanguage
import com.syedarhamraza.dialer.InCallActivity
import com.syedarhamraza.dialer.R
import org.json.JSONObject
import java.util.concurrent.Executors
import java.util.concurrent.Future
import java.util.concurrent.TimeUnit
import java.util.concurrent.TimeoutException

object CallNotifications {
    const val CHANNEL_INCOMING = "incoming_calls"
    private const val CHANNEL_INCOMING_QUIET = "incoming_calls_quiet"
    // vivo's own call screen's scene; its SystemUI ranks call islands above the others by it.
    private const val VIVO_SCENE = "INCALLING"
    private const val ID_INCOMING = 1
    private const val ANSWER_GREEN = 0xFF00BD13.toInt() // answerGreen in lib/features/in_call/call_controls.dart

    /** Whether the ringing notification was last posted without its pop-up for Full screen. */
    private var postedForScreen = false

    /**
     * Whether the ringing channel may pop up: as a banner, and over the lock screen as the call
     * screen (Android's full-screen intent needs a high-importance channel too). Users turn it down
     * from a long-press on the notification; it doesn't exist until the first call.
     */
    fun ringChannelPopsUp(context: Context): Boolean =
        (context.getSystemService(NotificationManager::class.java).getNotificationChannel(CHANNEL_INCOMING)?.importance
            ?: NotificationManager.IMPORTANCE_HIGH) >= NotificationManager.IMPORTANCE_HIGH

    /**
     * Android 14+ lets users revoke full-screen intents; without them calls only show in the shade.
     * vivo reports the permission granted but refuses it until its own switch is turned on, which
     * sets the app op to allowed (it stays "default" until then), so on vivo that's what counts.
     */
    fun fullScreenAllowed(context: Context): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE) return true
        if (callStyleRefused) return false // the skin strips them anyway
        if (!context.getSystemService(NotificationManager::class.java).canUseFullScreenIntent()) return false
        if (!Build.MANUFACTURER.equals("vivo", ignoreCase = true)) return true
        return context.getSystemService(android.app.AppOpsManager::class.java).unsafeCheckOpNoThrow(
            "android:use_full_screen_intent", android.os.Process.myUid(), context.packageName,
        ) == android.app.AppOpsManager.MODE_ALLOWED
    }

    /**
     * Xiaomi (MIUI, HyperOS) keeps the call screen off the lock screen and out of the background
     * behind its own permissions, Other permissions › Show on lock screen and Display pop-up windows
     * while running in the background (app ops 10020 and 10021). Only a clear "denied" counts:
     * a wrong warning would nag on every launch.
     */
    fun xiaomiPopupsAllowed(context: Context): Boolean {
        if (Build.MANUFACTURER.lowercase() !in setOf("xiaomi", "redmi", "poco")) return true
        val ops = context.getSystemService(android.app.AppOpsManager::class.java)
        val check = runCatching {
            android.app.AppOpsManager::class.java.getMethod(
                "checkOpNoThrow", Int::class.javaPrimitiveType, Int::class.javaPrimitiveType, String::class.java,
            )
        }.getOrNull() ?: return true
        return listOf(10020, 10021).none { op ->
            val mode = runCatching { check.invoke(ops, op, android.os.Process.myUid(), context.packageName) as Int }.getOrNull()
            mode == android.app.AppOpsManager.MODE_IGNORED || mode == android.app.AppOpsManager.MODE_ERRORED
        }
    }

    /**
     * Whether the ringing notification puts the call on screen by itself: a banner while [unlocked]
     * (vivo's island card there), the call screen over the lock screen. With notifications off,
     * the channel turned down or full-screen intents refused, the call would only ring.
     */
    fun popsUp(context: Context, unlocked: Boolean): Boolean {
        if (!context.getSystemService(NotificationManager::class.java).areNotificationsEnabled()) return false
        if (unlocked && islandOn(context)) return true // the island card rides the quiet channel
        return ringChannelPopsUp(context) && (unlocked || fullScreenAllowed(context))
    }

    /**
     * [screenOpening]: the call screen is opening by itself (Settings › Incoming call reminders ›
     * Full screen, or nothing else would pop up), so the notification stays quiet.
     * [refresh]: the caller's photo arrived; update the notification without popping it up again.
     */
    fun showIncoming(context: Context, callId: String, call: Call, screenOpening: Boolean = false, refresh: Boolean = false) {
        postedForScreen = screenOpening
        val res = AppLanguage.localized(context).resources
        val manager = context.getSystemService(NotificationManager::class.java)
        // On an unlocked vivo the Atomic Island card is the pop-up, and with the call screen up
        // (call waiting) the screen itself rings; a heads-up banner would double either.
        val unlocked = context.getSystemService(PowerManager::class.java).isInteractive &&
            !context.getSystemService(KeyguardManager::class.java).isKeyguardLocked
        val islandPhone = islandOn(context)
        val island = islandPhone && unlocked
        val quiet = screenOpening || island || InCallActivity.isFullScreen
        val channel = if (quiet) CHANNEL_INCOMING_QUIET else CHANNEL_INCOMING
        ensureChannel(
            manager, channel,
            res.getString(if (quiet) R.string.channel_incoming_quiet else R.string.channel_incoming),
            if (quiet) NotificationManager.IMPORTANCE_DEFAULT else NotificationManager.IMPORTANCE_HIGH,
            legacy = "incoming_calls_island",
        )

        val details = call.details
        // Never waits: a photo still being looked up shows when it arrives (photoArrived).
        val photo = callerIcon(context, details.handle?.schemeSpecificPart, wait = false)
        // Saved contact name first (Telecom looks it up), like the call screen.
        val caller = (if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) details.contactDisplayName else null)
            ?: Vault.nameFor(context, details.handle?.schemeSpecificPart)
            ?: details.callerDisplayName?.takeIf { it.isNotBlank() }
            ?: details.handle?.schemeSpecificPart?.takeIf { it.isNotBlank() }
            ?: res.getString(R.string.unknown)

        val fullScreen = PendingIntent.getActivity(
            context, 0, InCallActivity.intent(context),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        // Answer opens the call screen, as on stock Android. Unlocked, Settings › Keep answered calls
        // in the banner keeps it in vivo's island, or ColorOS's capsule when Live Alerts may show it
        // (OPPO ships it off: the answered call vanished into the shade). Never on realme, whose
        // capsule takes no other app: the answered call would vanish the same way.
        val keep = unlocked && CallPrefs.read(context)["answerInBanner"] != false &&
            (vivo || (oplusCapsule && !realme && !screenOpening && liveAlertsAllowed(manager)))
        val answer = if (keep) {
            CallActionReceiver.pendingIntent(context, CallActionReceiver.ACTION_ANSWER_IN_ISLAND, callId)
        } else {
            CallActionReceiver.answerIntent(context, callId)
        }
        val decline = CallActionReceiver.pendingIntent(context, CallActionReceiver.ACTION_DECLINE, callId)

        val builder = Notification.Builder(context, channel)
            .setSmallIcon(R.drawable.ic_stat_call)
            .setColor(ANSWER_GREEN)
            .setContentTitle(caller)
            .setContentText(res.getString(R.string.incoming_call))
            .setCategory(Notification.CATEGORY_CALL)
            .setOngoing(true)
            .setContentIntent(fullScreen)
            // CallStyle still needs a full-screen intent; not high priority when the island pops up instead.
            .setFullScreenIntent(fullScreen, !quiet)
            .setOnlyAlertOnce(refresh)

        // With vivo's island our island is the call's notification (below), and a CallStyle call
        // would get vivo's own call island next to it, so it's plain actions there, as in updateOngoing.
        val styled = callStyle(manager) && !(islandPhone && !screenOpening)
        if (styled) {
            val person = Person.Builder().setName(caller).setIcon(photo).setImportant(true).build()
            builder.setStyle(Notification.CallStyle.forIncomingCall(person, decline, answer))
        } else {
            builder.addAction(Notification.Action.Builder(null, res.getString(R.string.decline), decline).build())
            builder.addAction(Notification.Action.Builder(null, res.getString(R.string.answer), answer).build())
        }
        if ((oplusCapsule || xiaomiIsland) && !quiet && unlocked) {
            // ColorOS's capsule and HyperOS's island are fed by Live Updates; beside the banner only:
            // with the call screen up (or opening over the lock screen) it doubled it.
            builder.addExtras(Bundle().apply { putBoolean(Notification.EXTRA_REQUEST_PROMOTED_ONGOING, true) })
            builder.setShortCriticalText(res.getString(R.string.island_incoming)) // see updateOngoing
        }
        val icon = photo ?: Icon.createWithResource(context, R.drawable.island_caller) // LetterAvatar's no-photo person
        if (islandPhone && !screenOpening) {
            // As vivo's own: the card pops open only unlocked; locked, the full-screen intent opens the
            // call screen and the island stays on the lock screen to come back to it.
            // Answering here keeps the call in the island (unless turned off); the call screen is a tap away.
            builder.addExtras(
                vivoIslandExtras(
                    forceCard = unlocked, caller, res.getString(R.string.incoming_call), icon,
                    CallActionReceiver.pendingIntent(context, CallActionReceiver.ACTION_OPEN, callId),
                    buttons = listOf(
                        Icon.createWithResource(context, R.drawable.island_decline) to decline,
                        Icon.createWithResource(context, R.drawable.island_answer) to answer,
                    ),
                    glyph = Icon.createWithResource(context, R.drawable.island_phone),
                    rightTemplate = 4, // text + image; text only here
                    rightInfo = Bundle().apply {
                        // Like vivo's connected-call island: green glyph left, green text (its timer) right.
                        putCharSequence("island.superx.rightInfo.content", green(res.getString(R.string.island_incoming)))
                    },
                )
            )
        }

        if (post(manager, ID_INCOMING, builder.build())) {
            if (oplusCapsule) CapsuleTrace.record(context, ID_INCOMING, requested = !quiet && unlocked)
        } else if (styled) {
            callStyleRefused = true
            showIncoming(context, callId, call, screenOpening, refresh) // once more, with plain Answer and Decline
        }
    }

    /**
     * The Full screen call screen was left while still ringing (Home, Recents): post the ringing
     * notification as Banner does, so vivo's island card (or a banner) carries the call. Only
     * unlocked: reposting with the screen off would let the full-screen intent turn it back on.
     */
    fun restoreAfterScreen(context: Context) {
        if (!postedForScreen) return
        if (!context.getSystemService(PowerManager::class.java).isInteractive ||
            context.getSystemService(KeyguardManager::class.java).isKeyguardLocked
        ) return
        val (id, call) = CallManager.all().firstOrNull { CallManager.stateOf(it.second) == Call.STATE_RINGING } ?: return
        showIncoming(context, id, call)
    }

    private fun green(text: String) = SpannableString(text).apply {
        setSpan(ForegroundColorSpan(ANSWER_GREEN), 0, length, 0)
    }

    /**
     * vivo's Atomic Island extras, set as vivo's own call screen sets them (its incallui 17's
     * AtomicNotificationFactory and BaseNotificationAdapter): the expanded card is vivo's basic
     * template with [buttons] as its tappable images, the collapsed island [glyph] on the left and
     * [rightTemplate]/[rightInfo] on the right; a tap on the island opens the call screen.
     * [forceCard] pops the card open (vivo: only a ringing call on an unlocked phone). Every tap
     * target, [open] included, is a broadcast: on the lock screen vivo's SystemUI sends those at
     * once but holds an activity intent until the phone is unlocked.
     */
    private fun vivoIslandExtras(
        forceCard: Boolean, title: String, content: String, icon: Icon, open: PendingIntent,
        buttons: List<Pair<Icon, PendingIntent>>, glyph: Icon, rightTemplate: Int, rightInfo: Bundle,
    ) = Bundle().apply {
        val card = Bundle().apply {
            putParcelable("notification.superx.baseInfos.icon", icon)
            putCharSequence("notification.superx.baseInfos.title", title)
            putCharSequence("notification.superx.baseInfos.content", content)
            putInt("notification.superx.baseInfos.subInfo", 4) // image list, each with its own tap
            putParcelableArrayList("notification.superx.baseInfos.subImageList", ArrayList(buttons.map { it.first }))
            putParcelableArrayList("notification.superx.baseInfos.subInfoClickRespList", ArrayList(buttons.map { it.second }))
        }
        putInt("notification.superx.operation", 0) // vivo posts every update as 0 too
        putBoolean("notification.superx.dismissWhenKill", true)
        putBoolean("notification.superx.islandNotify", false)
        putBoolean("notification.superx.showNotify", false) // the island and its card only, no shade card
        putBoolean("notification.superx.sound", false) // Telecom rings
        putInt("notification.superx.template", 4) // basic card: the only one with several tappable images
        putInt("notification.superx.displays", 273)
        putString("notification.superx.scene", VIVO_SCENE)
        putBoolean("notification.superx.disableInvertColor", true)
        putParcelable("notification.superx.clickResp", open)
        putBundle("notification.superx.baseInfos", card)
        putBundle("notification.superx.shortInfos", Bundle().apply {
            putParcelable("notification.superx.shortInfos.image", icon)
            putParcelable("notification.superx.shortInfos.imageClickResp", open)
            putString("notification.superx.shortInfos.describeShort", content)
            putString("notification.superx.shortInfos.coreInfoShort", title)
        })
        putBundle("notification.superx.capsule", Bundle().apply {
            putInt("notification.superx.capsule.state", 1)
            putInt("notification.superx.capsule.showTime", -1)
            putBoolean("notification.superx.capsule.keyguardShow", true)
            putParcelable("notification.superx.capsule.icon", icon)
            putParcelable("notification.superx.capsule.clickResp", open)
            putString("notification.superx.capsule.content", title)
        })
        putBundle("notification.superx.island", Bundle().apply {
            if (forceCard) {
                putBoolean("island.superx.forceShowCard", true)
                putInt("island.superx.forceShowCardInt", 1)
                putBundle("island.superx.baseInfos", card)
            }
            // vivo shows an app's island on the lock screen only as a "system icon" island (its own
            // call screen is let through by package name); priority 3 is what vivo's call island has.
            putString("island.superx.business", "BUSINESS_SYSTEM_ICON")
            putInt("island.superx.priority", 3)
            putInt("island.superx.template", 4) // supports the large card
            putInt("island.superx.leftTemplate", 1) // image + text
            putBundle("island.superx.leftInfo", Bundle().apply { putParcelable("island.superx.leftInfo.icon", glyph) })
            putInt("island.superx.rightTemplate", rightTemplate)
            putBundle("island.superx.rightInfo", rightInfo)
            putParcelable("island.superx.clickResp", open)
            putInt("island.superx.showTime", -1) // stays until the call ends
            putBoolean("island.superx.forceShow", false)
            putInt("island.superx.islandClick", 1) // tap opens the call screen, as vivo's
            putInt("notification.superx.lightEffect.isLight", 0)
        })
    }

    /**
     * vivo's island is on: an island phone with both of its switches on (Settings.System, unset =
     * on), the check vivo's own call screen makes; off, it posts ordinary call notifications.
     */
    fun islandOn(context: Context): Boolean {
        if (!vivoIsland) return false
        val resolver = context.contentResolver
        return listOf("superx_statusbar_notification", "superx_notification_selector").all {
            runCatching { android.provider.Settings.System.getInt(resolver, it, 1) }.getOrDefault(1) == 1
        }
    }

    /**
     * A vivo with Atomic Island (its NotificationManager has vivo's island API). vivo's own
     * getSceneStatus says false for unapproved apps even though the card shows, so it isn't used.
     */
    private val vivoIsland: Boolean by lazy {
        capsuleAndroid &&
            Build.MANUFACTURER.equals("vivo", ignoreCase = true) &&
            NotificationManager::class.java.declaredMethods.any { it.name == "getSceneStatus" }
    }

    /** Any vivo, island or not; the beta's stock property opts out as for the capsules. */
    private val vivo: Boolean by lazy {
        Build.MANUFACTURER.equals("vivo", ignoreCase = true) && systemProperty("debug.onedialer.stock") != "1"
    }

    /** realme UI is ColorOS underneath, but its capsule shows only realme's own apps. */
    private val realme: Boolean by lazy { "realme" in "${Build.MANUFACTURER} ${Build.BRAND}".lowercase() }

    /**
     * OPPO, OnePlus and realme on Android 16+ share one capsule (Fluid Cloud / Live Alerts), fed by
     * Live Updates; only the ringing call uses it, a connected call is Android's own notification.
     * Every other phone (and these below 16) gets Android's own call notifications.
     */
    private val oplusCapsule: Boolean by lazy {
        capsuleAndroid && (
            Build.MANUFACTURER.lowercase() in setOf("oppo", "oneplus", "realme") ||
            // ColorOS ported to another maker's phone still reports that maker; its ROM version doesn't.
            systemProperty("ro.build.version.oplusrom").isNotEmpty()
            )
    }

    /**
     * Xiaomi, Redmi and POCO on Android 16+ (HyperOS 3): its island shows Live Updates, for the
     * ringing call and the connected one (1.0.0 asked on every phone, and Redmi users missed it).
     */
    private val xiaomiIsland: Boolean by lazy {
        capsuleAndroid && Build.MANUFACTURER.lowercase() in setOf("xiaomi", "redmi", "poco")
    }

    /** One Dialer's "Show in Live Alerts" switch is on: ColorOS answers false until it is. */
    private fun liveAlertsAllowed(manager: NotificationManager): Boolean =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA && manager.canPostPromotedNotifications()

    /**
     * Android 16+, where the capsules are used. Beta-only (docs/beta-only.md): after
     * `adb shell setprop debug.onedialer.stock 1` and an app restart, this phone gets the stock
     * notifications every other phone gets, as below Android 16.
     */
    private val capsuleAndroid: Boolean
        get() = Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA && systemProperty("debug.onedialer.stock") != "1"

    private fun systemProperty(name: String): String = runCatching {
        Class.forName("android.os.SystemProperties").getMethod("get", String::class.java).invoke(null, name) as String
    }.getOrDefault("")

    fun cancelIncoming(context: Context) {
        val manager = context.getSystemService(NotificationManager::class.java)
        manager.cancel(ID_INCOMING)
        manager.cancel("VIVO_SUPERX_TAG", ID_INCOMING) // vivo's tag for ending an atomic notification
    }

    /**
     * Shows the ongoing-call notification (Hang up, live timer) for the current call, or
     * removes it when there's none or an incoming call is ringing (that one has its own).
     */
    fun updateOngoing(context: Context, calls: List<Pair<String, Call>>) {
        val res = AppLanguage.localized(context).resources
        val manager = context.getSystemService(NotificationManager::class.java)
        val (callId, call) = shownOngoing(calls) ?: return removeOngoing(manager)
        val island = islandOn(context)
        if (calls.any { CallManager.stateOf(it.second) == Call.STATE_RINGING }) return removeOngoing(manager)

        // Not IMPORTANCE_LOW: Android 12+ and vivo hide silent notifications on the lock screen,
        // which left no way back to a call there. An existing channel's importance can't change.
        ensureChannel(
            manager, CHANNEL_ONGOING, res.getString(R.string.channel_ongoing), NotificationManager.IMPORTANCE_DEFAULT,
            legacy = "ongoing_calls",
        )
        val state = CallManager.stateOf(call)
        val details = call.details
        val caller = (if (details.hasProperty(Call.Details.PROPERTY_CONFERENCE)) res.getString(R.string.conference_call) else null)
            ?: (if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) details.contactDisplayName else null)
            ?: Vault.nameFor(context, details.handle?.schemeSpecificPart)
            ?: details.callerDisplayName?.takeIf { it.isNotBlank() }
            ?: details.handle?.schemeSpecificPart?.takeIf { it.isNotBlank() }
            ?: res.getString(R.string.unknown)
        val open = PendingIntent.getActivity(
            context, 1, InCallActivity.intent(context),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val hangUp = CallActionReceiver.pendingIntent(context, CallActionReceiver.ACTION_HANG_UP, callId)

        val status = when (state) {
            Call.STATE_ACTIVE -> res.getString(R.string.ongoing_call)
            Call.STATE_HOLDING -> res.getString(R.string.on_hold)
            else -> res.getString(R.string.calling_ellipsis)
        }
        val builder = Notification.Builder(context, CHANNEL_ONGOING)
            // vivo's call island shows this as-is: the same green glyph as the incoming island.
            // Elsewhere it's the status bar icon, which draws only the alpha: the colour PNG was a blank.
            .setSmallIcon(
                when {
                    island -> R.drawable.island_phone
                    state == Call.STATE_HOLDING -> R.drawable.ic_stat_call_held // AOSP's paused handset
                    else -> R.drawable.ic_stat_call
                },
            )
            .setColor(ANSWER_GREEN)
            .setContentTitle(caller)
            .setContentText(status)
            .setCategory(Notification.CATEGORY_CALL)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setContentIntent(open)
            // CallStyle needs a full-screen intent; not high priority,
            // so it never interrupts on its own.
            .setFullScreenIntent(open, false)

        if (state == Call.STATE_ACTIVE && details.connectTimeMillis > 0) {
            builder.setUsesChronometer(true).setWhen(details.connectTimeMillis).setShowWhen(true)
        }
        // On vivo a CallStyle call gets vivo's own call island next to ours, so it's a plain action there.
        val styled = callStyle(manager) && !island
        if (styled) {
            val person = Person.Builder().setName(caller).setIcon(callerIcon(context, details.handle?.schemeSpecificPart))
                .setImportant(true).build()
            builder.setStyle(Notification.CallStyle.forOngoingCall(person, hangUp))
        } else {
            builder.addAction(Notification.Action.Builder(null, res.getString(R.string.hang_up), hangUp).build())
        }
        if (xiaomiIsland) {
            builder.addExtras(Bundle().apply { putBoolean(Notification.EXTRA_REQUEST_PROMOTED_ONGOING, true) })
        }
        // vivo's island card has its own Speaker button (below).
        if (!island) {
            @Suppress("DEPRECATION") // CallAudioState still reports the route on API 34+
            val onSpeaker = CallManager.service?.callAudioState?.route == CallAudioState.ROUTE_SPEAKER
            builder.addAction(
                Notification.Action.Builder(
                    Icon.createWithResource(context, R.drawable.ic_stat_speaker),
                    // On: a full-length colour span is Android's way to set a call action's fill (the shade's button).
                    res.getString(if (onSpeaker) R.string.speaker_off else R.string.speaker).let {
                        if (onSpeaker) SpannableString(it).apply { setSpan(ForegroundColorSpan(Color.WHITE), 0, length, 0) } else it
                    },
                    CallActionReceiver.pendingIntent(context, CallActionReceiver.ACTION_SPEAKER, callId),
                ).apply {
                    // ColorOS's capsule fills a button's disc with this colour and tints the glyph to
                    // contrast (read from its SystemUI plugin): the lit Speaker, like vivo's. Ignored elsewhere.
                    if (onSpeaker) {
                        addExtras(Bundle().apply {
                            putInt("oplus_key_action_type", 1)
                            putString("oplus_key_action_config", JSONObject().put("oplus_bg_color", Color.WHITE).toString())
                        })
                    }
                }.build()
            )
        }
        if (island) {
            @Suppress("DEPRECATION") // CallAudioState still reports the route on API 34+
            val onSpeaker = CallManager.service?.callAudioState?.route == CallAudioState.ROUTE_SPEAKER
            // vivo drops island updates closer than 10 s apart, so only repost when the island changes.
            val key = listOf(callId, state, caller, onSpeaker, details.connectTimeMillis > 0).toString()
            if (key == islandKey) return
            islandKey = key
            // vivo's SuperXChronometer ticks text holding this JSON (read from its SystemUI plugin);
            // base is on the elapsedRealtime clock like Chronometer's. Keep the format fields: without
            // them vivo falls back to its own formatters, and the island's timer went back to 0:00 at
            // every whole minute (vivo redraws the island then). Its args: S (s), MS (m, s), HMS (h, m, s).
            val timer = details.connectTimeMillis.takeIf { state == Call.STATE_ACTIVE && it > 0 }?.let {
                JSONObject()
                    .put("base", SystemClock.elapsedRealtime() - (System.currentTimeMillis() - it))
                    .put("started", true)
                    .put("countDown", false)
                    .put("minUnit", "M")
                    .put("elapsedFormatS", "0:%1\$02d")
                    .put("elapsedFormatMS", "%1\$d:%2\$02d")
                    .put("elapsedFormatHMS", "%1\$d:%2\$02d:%3\$02d")
                    .toString()
            }
            builder.addExtras(
                vivoIslandExtras(
                    forceCard = false, caller, timer ?: status,
                    callerIcon(context, details.handle?.schemeSpecificPart)
                        ?: Icon.createWithResource(context, R.drawable.island_caller),
                    CallActionReceiver.pendingIntent(context, CallActionReceiver.ACTION_OPEN, callId),
                    buttons = listOf(
                        Icon.createWithResource(
                            context, if (onSpeaker) R.drawable.island_speaker_on else R.drawable.island_speaker,
                        ) to CallActionReceiver.pendingIntent(context, CallActionReceiver.ACTION_SPEAKER, callId),
                        Icon.createWithResource(context, R.drawable.island_decline) to hangUp,
                    ),
                    glyph = Icon.createWithResource(context, R.drawable.island_phone),
                    // Like vivo's own call island: green text, a live timer once the call connects.
                    rightTemplate = 4, // text + image; text only here
                    rightInfo = Bundle().apply {
                        val text = timer ?: res.getString(if (state == Call.STATE_HOLDING) R.string.on_hold else R.string.island_calling)
                        putCharSequence("island.superx.rightInfo.content", green(text))
                    },
                )
            )
        }
        if (!post(manager, ID_ONGOING, builder.build()) && styled) {
            callStyleRefused = true
            updateOngoing(context, calls) // once more, with a plain Hang up
        }
    }

    /**
     * Whether a call may use CallStyle: Android refuses (and the post threw) a CallStyle call without
     * a full-screen intent, which it strips when the user or the skin (HyperOS) turned them off.
     */
    private fun callStyle(manager: NotificationManager) = !callStyleRefused && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
        (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE || manager.canUseFullScreenIntent())

    /**
     * Android refused a CallStyle post even though [callStyle] allowed it (a skin that strips the
     * full-screen intent on its own): plain notifications from then on in this process, or a
     * ringing call would show nothing to answer it with.
     */
    @Volatile private var callStyleRefused = false

    // Never crash the in-call service over a refused notification; the call screen still works.
    private fun post(manager: NotificationManager, id: Int, notification: Notification): Boolean =
        runCatching { manager.notify(id, notification) }
            .onFailure { android.util.Log.w("CallNotifications", "not posted", it) }
            .isSuccess

    /** The call the ongoing notification describes, or null when none qualifies. */
    fun shownOngoing(calls: List<Pair<String, Call>>): Pair<String, Call>? =
        ongoingIndex(calls.map { CallManager.stateOf(it.second) })?.let { calls[it] }

    /** The in-call island's last posted look; null until it's created. */
    private var islandKey: String? = null

    private fun removeOngoing(manager: NotificationManager) {
        manager.cancel(ID_ONGOING)
        manager.cancel("VIVO_SUPERX_TAG", ID_ONGOING) // vivo's tag for ending an atomic notification
        islandKey = null
    }

    fun cancelOngoing(context: Context) {
        removeOngoing(context.getSystemService(NotificationManager::class.java))
        photos.clear() // A photo changed between calls is picked up next time.
        photoLookups.clear()
    }

    /** Channels created in this process, by id and localized name: each create is a binder call. */
    private val channels = HashSet<String>()

    /**
     * Creates a silent channel (Telecom plays the ringtone) once per process and name, deleting its
     * [legacy] predecessor, instead of on every post: this ran before every ringing notification.
     */
    private fun ensureChannel(manager: NotificationManager, id: String, name: String, importance: Int, legacy: String) {
        if (!channels.add("$id|$name")) return
        manager.deleteNotificationChannel(legacy)
        manager.createNotificationChannel(
            NotificationChannel(id, name, importance).apply {
                setSound(null, null)
                enableVibration(false)
            }
        )
    }

    /** Looked up once per number while calls last; the ongoing notification updates often. */
    private val photos = HashMap<String, Icon?>()

    /**
     * Starts looking up [number]'s photo before the call rings (the screening service answers
     * first), so the ringing notification usually has it without waiting.
     */
    fun prefetchPhoto(context: Context, number: String?) {
        if (!number.isNullOrBlank() && number !in photos) photoJob(context, number)
    }

    /**
     * [wait]: let the post wait briefly for a photo still being looked up. The ringing notification
     * never does: it went up 300-600 ms late on a slow contacts provider while the phone already rang.
     */
    private fun callerIcon(context: Context, number: String?, wait: Boolean = true): Icon? {
        if (number.isNullOrBlank()) return null
        // Not getOrPut: it treats a cached null (no photo, most callers) as missing and queried
        // contacts again on every update of the ongoing notification.
        if (number in photos) return photos[number]
        // The contacts provider can stall for seconds (an ANR from onCallAdded on realme), so the
        // lookup runs off the main thread; a slow photo shows from the next update instead.
        val job = photoJob(context, number)
        if (!wait) return null
        return try {
            job.get(PHOTO_WAIT_MS, TimeUnit.MILLISECONDS).also {
                photos[number] = it
                photoLookups.remove(number)
            }
        } catch (_: TimeoutException) {
            // Wait once only: every update of the ongoing notification waited again (twice a post with
            // the island), an ANR on a stalled provider. [photoArrived] still fills it in when it comes.
            photos[number] = null
            null
        } catch (_: Exception) {
            photoLookups.remove(number)
            photos[number] = null
            null
        }
    }

    private fun photoJob(context: Context, number: String): Future<Icon?> {
        val app = context.applicationContext
        return photoLookups.getOrPut(number) {
            photoThreads.submit<Icon?> { lookupPhoto(app, number).also { main.post { photoArrived(app, number, it) } } }
        }
    }

    /** On the main thread, like every other use of [photos] and [photoLookups]. */
    private fun photoArrived(context: Context, number: String, icon: Icon?) {
        if (photoLookups.remove(number) == null) return // a waiting post took it, or the calls ended
        photos[number] = icon
        // vivo pops its island card again on every post (and drops posts too close together).
        if (icon == null || vivoIsland) return
        val (id, call) = CallManager.all().firstOrNull { (_, c) ->
            CallManager.stateOf(c) == Call.STATE_RINGING && c.details.handle?.schemeSpecificPart == number
        } ?: return
        showIncoming(context, id, call, screenOpening = postedForScreen, refresh = true)
    }

    private val photoLookups = HashMap<String, Future<Icon?>>()
    private val photoThreads = Executors.newCachedThreadPool()
    private val main = android.os.Handler(android.os.Looper.getMainLooper())
    private const val PHOTO_WAIT_MS = 300L

    /** Some skins (ColorOS) show a person's icon as-is, so round it like the call screen's avatar. */
    private fun circle(source: Bitmap): Bitmap {
        val size = minOf(source.width, source.height)
        val out = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
        val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            shader = BitmapShader(source, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP).apply {
                setLocalMatrix(Matrix().apply {
                    setTranslate(-(source.width - size) / 2f, -(source.height - size) / 2f)
                })
            }
        }
        Canvas(out).drawCircle(size / 2f, size / 2f, size / 2f, paint)
        return out
    }

    /** The first contact for [number] that has a photo, matching the call screen's choice. */
    private fun lookupPhoto(context: Context, number: String): Icon? = try {
        val uri = Uri.withAppendedPath(ContactsContract.PhoneLookup.CONTENT_FILTER_URI, Uri.encode(number))
        val resolver = context.contentResolver
        val photo = resolver.query(uri, arrayOf(ContactsContract.PhoneLookup.PHOTO_THUMBNAIL_URI), null, null, null)
            ?.use { rows -> generateSequence { if (rows.moveToNext()) rows else null }.firstNotNullOfOrNull { it.getString(0) } }
        photo?.let { resolver.openInputStream(Uri.parse(it))?.use(BitmapFactory::decodeStream) }
            ?.let { Icon.createWithBitmap(circle(it)) }
    } catch (_: Exception) {
        null // No photo is better than no notification (e.g. contacts permission revoked).
    }

    private const val CHANNEL_ONGOING = "ongoing_calls_v2"
    private const val ID_ONGOING = 3
}

/** Which call states the ongoing notification describes, best first. */
private val ONGOING_PRIORITY = listOf(
    Call.STATE_ACTIVE, Call.STATE_DIALING, Call.STATE_CONNECTING, Call.STATE_HOLDING,
)

/** Index of the call the ongoing notification describes among [states], or null when none qualifies. */
internal fun ongoingIndex(states: List<Int>): Int? =
    states.indices.filter { states[it] in ONGOING_PRIORITY }.minByOrNull { ONGOING_PRIORITY.indexOf(states[it]) }

