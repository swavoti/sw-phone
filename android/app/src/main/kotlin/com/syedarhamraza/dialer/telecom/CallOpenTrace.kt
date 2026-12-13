package com.syedarhamraza.dialer.telecom

import android.app.ActivityManager
import android.app.NotificationManager
import android.app.usage.UsageStatsManager
import android.content.Context
import android.os.Build
import android.os.Process
import android.os.SystemClock
import android.util.Log
import com.google.firebase.crashlytics.FirebaseCrashlytics
import org.json.JSONObject
import kotlin.random.Random

/** Sent when a ringing call shows late; Crashlytics groups every report under one issue. */
class SlowIncomingCall(message: String) : Exception(message)

/**
 * How long a ringing call takes to reach the screen, step by step, in ms after Android created the
 * call (`Call.Details.creationTimeMillis`). Android rings right after our screening service answers
 * ([screened]), so `added` minus `screened` is how long it rang before our code even got the call
 * (Android starting the app's process: `process_started`), and `notified` when the banner or
 * call-screen notification went up. A slow one goes to Crashlytics as a [SlowIncomingCall] non-fatal, with each
 * step as a custom key. Main thread only. Timings and device state only, never the number.
 * Beta diagnostics: see docs/beta-only.md.
 */
object CallOpenTrace {
    /** Every step, so a report never carries a stale key from an earlier call (-1 = didn't happen). */
    private val steps = listOf(
        "process_started", "app_created", "screened", "added", "notified", "start_requested", "engine_ready", "activity_created", "activity_started",
        "activity_resumed", "first_frame", "fallback_banner", "ringing_ended",
    )

    /** A total past this is slow: users notice from about 1 s. */
    private const val SLOW_SCREEN_MS = 1_500L
    private const val SLOW_NOTIFICATION_MS = 1_000L
    /** The screen from the moment Android creates it (after a banner tap) to its first frame. */
    private const val SLOW_DRAW_MS = 1_000L

    private var callId: String? = null
    private var origin = 0L
    private var trace = JSONObject()

    /** When our screening service last answered Telecom (uptime ms); Telecom rings right after. */
    @Volatile var screened = 0L

    /**
     * A call started ringing; [createdAt] is its `creationTimeMillis`, [screenExpected] when the
     * call screen should open by itself.
     */
    fun begin(
        id: String, createdAt: Long, style: String, screenExpected: Boolean, locked: Boolean,
        engineCold: Boolean, mainEngine: Boolean, screenOff: Boolean,
    ) {
        if (callId != null) return // call waiting: keep timing the first one
        callId = id
        val now = SystemClock.uptimeMillis()
        origin = now - (System.currentTimeMillis() - createdAt).coerceIn(0, 60_000)
        trace = JSONObject()
            .put("style", style)
            .put("screen_expected", screenExpected)
            .put("locked", locked)
            .put("engine_cold", engineCold)
            .put("main_engine_running", mainEngine)
            // The screen was off: a locked call screen waits for it to turn on, Android's time, not ours.
            .put("screen_off", screenOff)
            // Positive: Android started the app's process for this call (OEM killers make most calls this).
            .put("process_started", Process.getStartUptimeMillis() - origin)
            // Minus process_started: content providers and the Flutter loader, before any of our code.
            .put("app_created", com.syedarhamraza.dialer.DialerApplication.createdAt - origin)
            .put("added", now - origin)
        screened.takeIf { it >= origin - 1_000 }?.let { trace.put("screened", it - origin) }
    }

    fun mark(step: String) {
        if (callId == null || trace.has(step)) return
        trace.put(step, SystemClock.uptimeMillis() - origin)
        if (Log.isLoggable(TAG, Log.DEBUG)) Log.d(TAG, trace.toString())
    }

    /**
     * What decides whether the ringing call pops up at all, which a phone can change a day after an
     * update (the skin's battery manager, Android's standby buckets, a pop-up turned off).
     */
    fun recordState(context: Context) {
        if (callId == null) return
        runCatching {
            val manager = context.getSystemService(NotificationManager::class.java)
            trace.put("notifications_on", manager.areNotificationsEnabled())
                .put("full_screen_allowed", CallNotifications.fullScreenAllowed(context))
                .put("xiaomi_popups_allowed", CallNotifications.xiaomiPopupsAllowed(context))
                // Banner style's channel; -1 until a banner was first posted.
                .put("ring_channel_importance", manager.getNotificationChannel(CallNotifications.CHANNEL_INCOMING)?.importance ?: -1)
                .put("standby_bucket", context.getSystemService(UsageStatsManager::class.java).appStandbyBucket)
                .put("background_restricted", context.getSystemService(ActivityManager::class.java).isBackgroundRestricted)
                // Do Not Disturb hides a call's pop-up and keeps the call screen from opening.
                .put("dnd", manager.currentInterruptionFilter > NotificationManager.INTERRUPTION_FILTER_ALL)
        }
    }

    /**
     * The last ringing call's trace, sent or not, for Settings › Report lag: a call that rang with
     * nothing on screen may not have reached Crashlytics on its own. Any thread (the lag watchdog).
     */
    fun last(): JSONObject? = runCatching { JSONObject(trace.toString()) }.getOrNull()

    /** The call screen drew its first frame: the trace is complete. */
    fun shown() {
        mark("first_frame")
        finish("shown")
    }

    /** [id] stopped ringing (answered from the notification, declined, missed) before the screen drew. */
    fun ringingEnded(id: String?) {
        if (id == null || id != callId) return
        mark("ringing_ended")
        finish("ringing_ended")
    }

    private fun finish(outcome: String) {
        if (callId == null) return
        callId = null
        val t = trace.put("outcome", outcome)
        val frame = t.optLong("first_frame", -1)
        val created = t.optLong("activity_created", -1)
        val notified = t.optLong("notified", -1)
        val importance = t.optInt("ring_channel_importance", -1)
        val banner = t.optString("style") != "full" || t.has("fallback_banner")
        val reason = when {
            // These three open the call screen directly now: silent only when it never drew.
            frame < 0 && !t.optBoolean("notifications_on", true) -> "rang silently: notifications turned off"
            frame < 0 && t.optBoolean("locked") && !t.optBoolean("full_screen_allowed", true) -> "rang silently: full-screen calls not allowed"
            frame < 0 && banner && !t.optBoolean("locked") && importance in 0 until NotificationManager.IMPORTANCE_HIGH ->
                "rang silently: ringing pop-up turned down (importance $importance)"
            frame < 0 && !t.optBoolean("xiaomi_popups_allowed", true) -> "rang silently: Xiaomi lock screen or background pop-ups off"
            frame < 0 && t.optBoolean("dnd") -> "rang silently: Do Not Disturb"
            t.optBoolean("screen_expected") && frame < 0 -> "screen never drew"
            t.optBoolean("screen_expected") && frame > SLOW_SCREEN_MS -> "screen after ${frame} ms"
            frame >= 0 && created >= 0 && frame - created > SLOW_DRAW_MS -> "screen drew ${frame - created} ms after opening"
            notified > SLOW_NOTIFICATION_MS -> "notification after $notified ms"
            else -> null
        }
        if (Log.isLoggable(TAG, Log.DEBUG)) Log.d(TAG, "${reason ?: "fast"}: $t")
        reason ?: return
        // A call that never showed always goes; a late one goes 1 in 20: at full rate it was 82% of
        // all Crashlytics events and hid real crashes.
        val failed = reason.startsWith("rang silently") || reason == "screen never drew"
        if (!failed && Random.nextInt(20) != 0) return
        runCatching {
            // Firebase starts in the background (DialerApplication); long done by now, but never drop a report to it.
            com.syedarhamraza.dialer.DialerApplication.awaitFirebase()
            val crashlytics = FirebaseCrashlytics.getInstance()
            steps.forEach { crashlytics.setCustomKey("call_open_$it", t.optLong(it, -1)) }
            listOf("style", "outcome").forEach { crashlytics.setCustomKey("call_open_$it", t.optString(it)) }
            listOf(
                "screen_expected", "locked", "screen_off", "engine_cold", "main_engine_running", "dnd",
                "notifications_on", "full_screen_allowed", "xiaomi_popups_allowed", "background_restricted",
            ).forEach { crashlytics.setCustomKey("call_open_$it", t.optBoolean(it)) }
            listOf("ring_channel_importance", "standby_bucket").forEach { crashlytics.setCustomKey("call_open_$it", t.optInt(it, -1)) }
            crashlytics.log("call_open $t")
            crashlytics.recordException(SlowIncomingCall("${t.optString("style")}: $reason"))
        } // No Firebase (no google-services.json): nothing to send to.
    }

    // To watch it on a test phone: adb shell setprop log.tag.OneDialerCallOpen DEBUG
    private const val TAG = "OneDialerCallOpen"
}
