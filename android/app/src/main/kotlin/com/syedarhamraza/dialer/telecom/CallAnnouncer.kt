package com.syedarhamraza.dialer.telecom

import android.app.NotificationManager
import android.content.Context
import android.content.res.Configuration
import android.media.AudioAttributes
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.os.Build
import android.os.Handler
import android.os.HandlerThread
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import android.telecom.Call
import android.telecom.TelecomManager
import com.syedarhamraza.dialer.AppLanguage
import com.syedarhamraza.dialer.R
import java.util.Locale

/**
 * Settings › Announce incoming calls: says who's calling while it rings, as ColorOS does. Telecom
 * plays the ringtone and Android refuses audio focus during a ring, so the ring volume is lowered
 * while each sentence plays and put back after. Says it [TIMES] times at most, [GAP_MS] apart.
 * Runs on its own thread: TextToSpeech calls block on the speech engine (3 s seen on a MediaTek
 * OPPO), and the main thread is Flutter's. All state below is only touched on that thread.
 */
object CallAnnouncer {
    private const val TIMES = 3
    private const val GAP_MS = 3000L
    private const val FILE = "call_announcer"
    private const val SAVED_VOLUME = "ringVolume"

    private val handler by lazy { Handler(HandlerThread("call-announcer").apply { start() }.looper) }
    private var tts: TextToSpeech? = null
    private var ready = false
    private var call: Call? = null
    private var text = ""
    private var left = 0
    private lateinit var app: Context

    /** Whether a call ringing now is announced: [mode] is "off", "always" or "custom" ("headset" before it). */
    fun shouldAnnounce(
        mode: String, bluetoothOn: Boolean, wiredOn: Boolean, bluetooth: Boolean, wired: Boolean,
        ringerNormal: Boolean, dndLetsItRing: Boolean, otherCalls: Boolean,
    ): Boolean {
        // Silent, Vibrate or Do Not Disturb: no sound at all. Never into a live call (call waiting).
        if (!ringerNormal || !dndLetsItRing || otherCalls) return false
        return when (mode) {
            "always" -> true
            "custom", "headset" -> (bluetoothOn && bluetooth) || (wiredOn && wired)
            else -> false
        }
    }

    fun isBluetooth(type: Int) = type in BLUETOOTH
    fun isWired(type: Int) = type in WIRED

    private val BLUETOOTH = setOf(
        AudioDeviceInfo.TYPE_BLUETOOTH_A2DP,
        AudioDeviceInfo.TYPE_BLUETOOTH_SCO,
        26, // AudioDeviceInfo.TYPE_BLE_HEADSET, API 31
        27, // AudioDeviceInfo.TYPE_BLE_SPEAKER, API 31
    )
    private val WIRED = setOf(
        AudioDeviceInfo.TYPE_WIRED_HEADSET,
        AudioDeviceInfo.TYPE_WIRED_HEADPHONES,
        AudioDeviceInfo.TYPE_USB_HEADSET,
    )

    /** From DialerInCallService.onCallAdded, for a call that rings. */
    fun start(context: Context, call: Call) {
        val prefs = CallPrefs.read(context)
        val audio = context.getSystemService(AudioManager::class.java) ?: return
        // Device types need no Bluetooth permission, only their names would.
        val outputs = audio.getDevices(AudioManager.GET_DEVICES_OUTPUTS).map { it.type }
        val wanted = shouldAnnounce(
            prefs["announceCalls"] as String, prefs["announceBluetooth"] == true, prefs["announceWired"] == true,
            outputs.any(::isBluetooth), outputs.any(::isWired),
            audio.ringerMode == AudioManager.RINGER_MODE_NORMAL, dndLetsItRing(context, call),
            CallManager.all().size > 1,
        )
        if (!wanted) return
        val appContext = context.applicationContext
        handler.post { begin(appContext, call) }
    }

    /** Stops speaking at once (answered, declined, missed, removed, ringer silenced) and puts the ring volume back. */
    fun stop(context: Context) {
        val appContext = context.applicationContext
        handler.postAtFrontOfQueue {
            call = null
            handler.removeCallbacks(next)
            tts?.stop()
            restoreVolume(appContext)
        }
    }

    /** The service is going away: free the speech engine. */
    fun release(context: Context) {
        stop(context)
        handler.post {
            runCatching { tts?.shutdown() }
            tts = null
            ready = false
        }
    }

    /** DND lets a call ring when it's off, or (API 33+) when the call is one DND lets through. */
    private fun dndLetsItRing(context: Context, call: Call): Boolean {
        val nm = context.getSystemService(NotificationManager::class.java) ?: return true
        if (nm.currentInterruptionFilter <= NotificationManager.INTERRUPTION_FILTER_ALL) return true
        if (Build.VERSION.SDK_INT < 33) return false
        val handle = call.details.handle ?: return false
        return runCatching { nm.matchesCallFilter(handle) }.getOrDefault(false)
    }

    private fun begin(context: Context, ringing: Call) {
        app = context
        call = ringing
        left = TIMES
        if (ready) return prepareAndSpeak()
        if (tts != null) return // still starting; it speaks for [call] once ready
        // Bound to the app, not the service: the service's shutdown runs after Android unbinds it.
        tts = TextToSpeech(context) { status ->
            handler.post {
                ready = status == TextToSpeech.SUCCESS
                if (!ready) {
                    runCatching { tts?.shutdown() }
                    tts = null
                    return@post
                }
                tts?.setAudioAttributes(
                    AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_ASSISTANCE_ACCESSIBILITY)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build()
                )
                tts?.setOnUtteranceProgressListener(progress)
                prepareAndSpeak()
            }
        }
    }

    private fun prepareAndSpeak() {
        val ringing = call ?: return
        val engine = tts ?: return
        text = sentence(engine, ringing)
        speakNext()
    }

    private val next = Runnable { speakNext() }

    private fun speakNext() {
        val ringing = call ?: return
        if (left <= 0 || CallManager.stateOf(ringing) != Call.STATE_RINGING) return
        left--
        tts?.speak(text, TextToSpeech.QUEUE_FLUSH, null, "announce")
    }

    private val progress = object : UtteranceProgressListener() {
        override fun onStart(id: String?) {
            handler.post { if (call != null) duckVolume() }
        }

        override fun onDone(id: String?) {
            handler.post {
                restoreVolume(app)
                handler.postDelayed(next, GAP_MS)
            }
        }

        @Deprecated("Deprecated in Java")
        override fun onError(id: String?) {
            handler.post { restoreVolume(app) }
        }

        override fun onStop(id: String?, interrupted: Boolean) {
            handler.post { restoreVolume(app) }
        }
    }

    /**
     * The words in the app's language (Settings › Language) and a voice that speaks it. Without
     * that voice, English words in an English voice, so the two always match.
     */
    private fun sentence(engine: TextToSpeech, ringing: Call): String {
        var res = AppLanguage.localized(app).resources
        val wanted = res.configuration.locales[0]
        // The language the strings actually resolved to (a French phone gets the English ones).
        val textLanguage = res.getString(R.string.tts_language)
        var locale = if (wanted.language == textLanguage) wanted else Locale.forLanguageTag(textLanguage)
        if (engine.isLanguageAvailable(locale) < TextToSpeech.LANG_AVAILABLE) {
            locale = Locale.ENGLISH
            res = app.createConfigurationContext(Configuration(res.configuration).apply { setLocale(locale) }).resources
        }
        engine.setLanguage(locale)
        val details = ringing.details
        val name = (if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) details.contactDisplayName else null)
            ?: details.callerDisplayName?.takeIf {
                it.isNotBlank() && details.callerDisplayNamePresentation == TelecomManager.PRESENTATION_ALLOWED
            }
        val number = details.handle?.schemeSpecificPart
            ?.takeIf { it.isNotBlank() && details.handlePresentation == TelecomManager.PRESENTATION_ALLOWED }
            // Digit by digit, not "three billion…".
            ?.toList()?.joinToString(" ")
        val who = name ?: number ?: return res.getString(R.string.unknown_caller)
        return res.getString(R.string.announce_calling, who)
    }

    private fun prefs(context: Context) = context.getSharedPreferences(FILE, Context.MODE_PRIVATE)

    /** Lowers the ringtone under the voice; never to 0, which would change the ringer mode. */
    private fun duckVolume() {
        val audio = app.getSystemService(AudioManager::class.java) ?: return
        val saved = prefs(app)
        if (saved.contains(SAVED_VOLUME)) return
        val volume = audio.getStreamVolume(AudioManager.STREAM_RING)
        if (volume <= 1) return
        // Saved first, so a crash mid-sentence can't leave the ring quiet (the service restores it on start).
        saved.edit().putInt(SAVED_VOLUME, volume).commit()
        runCatching { audio.setStreamVolume(AudioManager.STREAM_RING, maxOf(1, volume / 3), 0) }
    }

    /** Puts the ring volume back if [duckVolume] lowered it. Any thread. */
    fun restoreVolume(context: Context) {
        val saved = prefs(context)
        if (!saved.contains(SAVED_VOLUME)) return
        val volume = saved.getInt(SAVED_VOLUME, 0)
        runCatching { context.getSystemService(AudioManager::class.java)?.setStreamVolume(AudioManager.STREAM_RING, volume, 0) }
        saved.edit().remove(SAVED_VOLUME).commit()
    }
}
