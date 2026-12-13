package com.syedarhamraza.dialer

import android.os.Process
import android.os.SystemClock
import android.util.Log
import org.json.JSONObject

/**
 * When each step of the last main-screen launch happened, in ms after the process started
 * (`SystemClock.uptimeMillis`, the clock Dart's `Timeline.now` uses too). Lag reports carry it, so
 * a Report lag sent right after opening the app shows where the time before the first frame went
 * (vivo's black screen). Timings only. Beta diagnostics: see docs/beta-only.md.
 */
object StartupTrace {
    /** The steps Dart may mark; anything else is dropped. */
    private val dartSteps = setOf("main_start", "main_ready", "first_frame_built", "first_frame_rastered")

    private var trace = JSONObject()
    private var origin = 0L

    /** A new main window; [newEngine] when it has to start the main engine (none was running). */
    @Synchronized
    fun begin(newEngine: Boolean) {
        val now = SystemClock.uptimeMillis()
        val processStart = Process.getStartUptimeMillis()
        // A process that has been running a while (a warm start) counts from this window instead.
        val cold = now - processStart < 10_000
        origin = if (cold) processStart else now
        trace = JSONObject().put("kind", if (cold) "cold" else if (newEngine) "warm" else "warm_engine_kept")
        mark("activity_create", now)
    }

    @Synchronized
    fun mark(step: String, at: Long = SystemClock.uptimeMillis()) {
        if (origin == 0L || trace.has(step)) return
        trace.put(step, (at - origin).coerceIn(-60_000, 600_000))
        // To watch it on a test phone: adb shell setprop log.tag.OneDialerStartup DEBUG
        if (Log.isLoggable(TAG, Log.DEBUG)) Log.d(TAG, trace.toString())
    }

    private const val TAG = "OneDialerStartup"

    fun markFromDart(step: String?, at: Long?) {
        if (step in dartSteps && at != null) mark(step!!, at)
    }

    @Synchronized
    fun json(): JSONObject = JSONObject(trace.toString())
}
