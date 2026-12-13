package com.syedarhamraza.dialer.telecom

import android.app.ActivityManager
import android.app.KeyguardManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.media.AudioManager
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.os.VibrationEffect
import android.os.Vibrator
import android.telecom.Call
import android.telecom.CallAudioState
import android.telecom.InCallService
import android.telecom.VideoProfile
import androidx.core.content.ContextCompat
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngineCache
import com.syedarhamraza.dialer.InCallActivity
import com.syedarhamraza.dialer.InCallEngine

/**
 * Telecom binds to this service for every call once the app holds the default dialer role.
 * It tracks calls, keeps the call notifications and the proximity sensor in sync, and
 * surfaces the UI; the screens themselves live in Flutter.
 */
class DialerInCallService : InCallService() {
    private var proximityLock: PowerManager.WakeLock? = null
    private var pocketGuard = false
    private val handler = Handler(Looper.getMainLooper())
    private val onCallsChanged = {
        CallNotifications.updateOngoing(this, CallManager.all())
        updateProximity()
        RecorderCompanion.onCallsChanged(this)
    }

    /**
     * Unlocked while a call still rings with nothing on screen: the phone kept the lock screen's
     * call screen from opening (Xiaomi's Show on Lock screen, a refused full-screen intent), and
     * its notification went up locked, with no banner. Pop it up now, as an unlocked ring would.
     */
    private val onUnlocked = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            if (InCallActivity.isFullScreen || InCallActivity.isOpening) return
            val (id, call) = CallManager.all().firstOrNull { CallManager.stateOf(it.second) == Call.STATE_RINGING } ?: return
            val service = this@DialerInCallService
            val openScreen = CallPrefs.read(service)["incomingStyle"] == "full" || !CallNotifications.popsUp(service, unlocked = true)
            CallNotifications.showIncoming(service, id, call, screenOpening = openScreen)
            if (openScreen) {
                InCallActivity.start(service)
                fallBackToBanner(id, call, secondChance = true)
            }
        }
    }

    override fun onCreate() {
        super.onCreate()
        CallManager.service = this
        // A crash mid-announcement can't leave the ring volume lowered.
        CallAnnouncer.restoreVolume(this)
        // Telecom binds before the first call: load Flutter's native library and snapshot in the
        // background now, so building the call screen's engine on a cold process waits less.
        FlutterInjector.instance().flutterLoader().startInitialization(applicationContext)
        CallManager.addListener(onCallsChanged)
        RecorderCompanion.watch(this)
        ContextCompat.registerReceiver(this, onUnlocked, IntentFilter(Intent.ACTION_USER_PRESENT), ContextCompat.RECEIVER_NOT_EXPORTED)
        val power = getSystemService(PowerManager::class.java)
        if (power.isWakeLockLevelSupported(PowerManager.PROXIMITY_SCREEN_OFF_WAKE_LOCK)) {
            proximityLock = power.newWakeLock(PowerManager.PROXIMITY_SCREEN_OFF_WAKE_LOCK, "dialer:proximity")
        }
    }

    override fun onDestroy() {
        CallFlash.stop()
        CallAnnouncer.release(this)
        handler.removeCallbacksAndMessages(null)
        CallManager.removeListener(onCallsChanged)
        RecorderCompanion.unwatch(this)
        unregisterReceiver(onUnlocked)
        CallManager.service = null
        CallNotifications.cancelIncoming(this)
        CallNotifications.cancelOngoing(this)
        proximityLock?.takeIf { it.isHeld }?.release()
        super.onDestroy()
    }

    override fun onCallAdded(call: Call) {
        // Before the call is added: its notification may turn the screen on.
        pocketGuard = !getSystemService(PowerManager::class.java).isInteractive
        val id = CallManager.onCallAdded(call)
        if (CallManager.stateOf(call) == Call.STATE_RINGING) {
            val prefs = CallPrefs.read(this)
            // Incoming: the ringing notification puts it on screen (a banner, or over the lock screen
            // the call screen). Settings › Full screen opens the call screen while unlocked instead,
            // and so does any call the notification can't pop up for (notifications or their pop-up
            // turned off, full-screen intents refused): it used to ring with nothing to answer.
            val unlocked = getSystemService(PowerManager::class.java).isInteractive &&
                !getSystemService(KeyguardManager::class.java).isKeyguardLocked
            // vivo's SystemUI hides an app's island while that app is in front, so with One Dialer
            // open a ringing call opens the call screen, as vivo's island card would have popped.
            val islandHidden = unlocked && CallNotifications.islandOn(this) && appInFront()
            val openScreen = !InCallActivity.isFullScreen &&
                ((prefs["incomingStyle"] == "full" && unlocked) || islandHidden || !CallNotifications.popsUp(this, unlocked))
            CallOpenTrace.begin(
                id, createdAt = call.details.creationTimeMillis, style = prefs["incomingStyle"].toString(),
                // Locked, the full-screen intent opens it in either style.
                screenExpected = openScreen || (!unlocked && !InCallActivity.isFullScreen), locked = !unlocked,
                engineCold = !FlutterEngineCache.getInstance().contains(InCallEngine.ID),
                mainEngine = com.syedarhamraza.dialer.MainEngine.running,
                screenOff = pocketGuard,
            )
            CallNotifications.showIncoming(this, id, call, screenOpening = openScreen)
            CallOpenTrace.mark("notified")
            CallOpenTrace.recordState(this)
            CallFlash.start(this)
            if (openScreen) {
                InCallActivity.start(this)
                CallOpenTrace.mark("start_requested")
                fallBackToBanner(id, call, secondChance = true)
            }
            CallAnnouncer.start(this, call)
            if (prefs["autoAnswer"] == true && CallManager.all().size == 1 && headsetConnected()) {
                handler.postDelayed({
                    if (CallManager.idOf(call) != null && CallManager.stateOf(call) == Call.STATE_RINGING) {
                        call.answer(VideoProfile.STATE_AUDIO_ONLY)
                    }
                }, (prefs["autoAnswerDelay"] as Int) * 1000L)
            }
        } else {
            InCallActivity.start(this)
        }
        // Warm the call screen's Flutter engine only now: building it (~0.5 s on a cold start) used
        // to hold up the ringing notification while vivo's flash and edge glow already ran.
        InCallEngine.ensure(this)
        CallOpenTrace.mark("engine_ready")
    }

    /** If Android blocked the call screen, ring with the banner after all rather than silently. */
    private fun fallBackToBanner(id: String, call: Call, secondChance: Boolean) {
        handler.postDelayed({
            if (InCallActivity.isFullScreen || CallManager.idOf(call) == null ||
                CallManager.stateOf(call) != Call.STATE_RINGING
            ) return@postDelayed
            // Created but not shown yet (a slow phone): another wait, not a banner over it.
            if (secondChance && InCallActivity.isOpening) {
                fallBackToBanner(id, call, secondChance = false)
            } else {
                CallOpenTrace.mark("fallback_banner")
                CallNotifications.showIncoming(this, id, call)
            }
        }, 1500)
    }

    override fun onCallRemoved(call: Call) {
        CallOpenTrace.ringingEnded(CallManager.idOf(call))
        CallManager.onCallRemoved(call)
        if (CallManager.all().none { (_, c) -> CallManager.stateOf(c) == Call.STATE_RINGING }) {
            CallFlash.stop()
            CallAnnouncer.stop(this)
            VipRing.restore(this)
        }
        if (!CallManager.hasCalls) {
            // Telecom writes the call log a moment after the call ends; then the vault takes its calls.
            val app = applicationContext
            android.os.Handler(mainLooper).postDelayed({ Thread { Vault.sweepCallLog(app) }.start() }, 3_000)
            CallNotifications.cancelIncoming(this)
            // The app ran: a good moment for a due auto backup (never during a call).
            com.syedarhamraza.dialer.AutoBackup.runIfDue(this)
        }
    }

    /** Settings › Answer/End calls: a buzz on answer and hang-up, and the speaker on answer. */
    fun onStateChanged(call: Call, from: Int?, to: Int) {
        if (from == Call.STATE_RINGING) {
            CallOpenTrace.ringingEnded(CallManager.idOf(call))
            CallAnnouncer.stop(this)
            CallFlash.stop()
            if (CallManager.all().none { (_, c) -> CallManager.stateOf(c) == Call.STATE_RINGING }) VipRing.restore(this)
        }
        if (!CallPrefs.buzzes(from, to)) return
        val prefs = CallPrefs.read(this)
        if (prefs["vibrateAnswerEnd"] == true) {
            getSystemService(Vibrator::class.java)?.vibrate(VibrationEffect.createPredefined(VibrationEffect.EFFECT_HEAVY_CLICK))
        }
        // Not with a headset or car kit connected, as ColorOS.
        @Suppress("DEPRECATION")
        if (CallPrefs.goesLive(from, to) && prefs["speakerDefault"] == true &&
            callAudioState?.route == CallAudioState.ROUTE_EARPIECE
        ) setAudioRoute(CallAudioState.ROUTE_SPEAKER)
    }

    private fun headsetConnected() = getSystemService(AudioManager::class.java)
        .getDevices(AudioManager.GET_DEVICES_OUTPUTS).any { CallPrefs.isHeadset(it.type) }

    /** The user silenced the ringer (a volume or power key): the announcement goes quiet too. */
    override fun onSilenceRinger() {
        CallAnnouncer.stop(this)
    }

    /** TelecomManager.showInCallScreen (the return-to-call banner) lands here; without it nothing opens. */
    override fun onBringToForeground(showDialpad: Boolean) {
        if (CallManager.all().isNotEmpty()) InCallActivity.start(this)
    }

    @Deprecated("Replaced by onCallEndpointChanged on API 34+, still delivered on all versions")
    override fun onCallAudioStateChanged(audioState: CallAudioState) {
        CallManager.notifyChanged()
    }

    /** One of our activities is the one on screen. */
    private fun appInFront() = ActivityManager.RunningAppProcessInfo().also {
        ActivityManager.getMyMemoryState(it)
    }.importance == ActivityManager.RunningAppProcessInfo.IMPORTANCE_FOREGROUND

    /** Screen off at the ear; see [proximityWanted]. */
    fun updateProximity() {
        val lock = proximityLock ?: return

        @Suppress("DEPRECATION") // CallAudioState still reports the route on API 34+
        val onEarpiece = callAudioState?.route?.let { it == CallAudioState.ROUTE_EARPIECE } ?: true
        // Settings › Proximity sensor; a change mid-call applies at the next route or state change.
        val wanted = proximityWanted(
            CallPrefs.read(this)["proximitySensor"] != false, onEarpiece,
            CallManager.all().map { CallManager.stateOf(it.second) }, pocketGuard,
        )
        if (wanted && !lock.isHeld) lock.acquire()
        if (!wanted && lock.isHeld) lock.release(PowerManager.RELEASE_FLAG_WAIT_FOR_NO_PROXIMITY)
    }
}

/**
 * Whether the ear sensor runs, as in vivo's and Android's own phone apps: on the earpiece only (a
 * wired headset, speaker or Bluetooth keeps the screen on), for a live call whether or not the call
 * screen is up. While a call rings, only as a pocket guard: when the screen was already off as the
 * call came in, a covered sensor keeps it off, so the phone can't be answered in a pocket.
 */
internal fun proximityWanted(enabled: Boolean, onEarpiece: Boolean, states: List<Int>, pocketGuard: Boolean): Boolean =
    enabled && onEarpiece && if (Call.STATE_RINGING in states) {
        pocketGuard
    } else {
        states.any { it == Call.STATE_ACTIVE || it == Call.STATE_DIALING || it == Call.STATE_CONNECTING }
    }
