package com.syedarhamraza.dialer.telecom

import android.app.Notification
import android.app.NotificationManager
import android.content.Context
import android.os.Build
import android.os.Handler
import android.os.Looper
import org.json.JSONObject

/**
 * Whether Android made the last ringing card a Live Update, the only way into ColorOS / realme UI's
 * Live Alerts: realme on Android 16 reported One Dialer missing there. Kept in prefs so a Report lag
 * sent after the call carries it (LagDiagnostics). No numbers or names. Beta diagnostics: see
 * docs/beta-only.md.
 */
object CapsuleTrace {
    private const val PREFS = "capsule_trace"
    private const val KEY = "last"

    /** Reads the card back a second after [id] was posted: Android decides promotion as it enqueues. */
    fun record(context: Context, id: Int, requested: Boolean) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.BAKLAVA) return
        val app = context.applicationContext
        Handler(Looper.getMainLooper()).postDelayed({
            runCatching {
                val manager = app.getSystemService(NotificationManager::class.java)
                val posted = manager.activeNotifications.firstOrNull { it.id == id }?.notification
                val trace = JSONObject()
                    .put("at", System.currentTimeMillis())
                    .put("requested", requested)
                    .put("posted", posted != null)
                    .put("canPost", manager.canPostPromotedNotifications())
                if (posted != null) {
                    trace.put("promoted", posted.flags and Notification.FLAG_PROMOTED_ONGOING != 0)
                        .put("promotable", posted.hasPromotableCharacteristics())
                        .put("style", posted.extras.getString(Notification.EXTRA_TEMPLATE)?.substringAfterLast('$'))
                        .put("importance", manager.getNotificationChannel(posted.channelId)?.importance)
                }
                app.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString(KEY, trace.toString()).apply()
            }
        }, 1000)
    }

    fun json(context: Context): JSONObject? = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        .getString(KEY, null)?.let { runCatching { JSONObject(it) }.getOrNull() }
}
