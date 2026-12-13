package com.syedarhamraza.dialer

import android.content.Context
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache

/**
 * A Flutter engine running the `inCallMain` entrypoint, created when Telecom binds
 * [com.syedarhamraza.dialer.telecom.DialerInCallService] so the call screen opens instantly.
 */
object InCallEngine {
    const val ID = "in_call"
    private const val ENTRYPOINT = "inCallMain"

    private var bridge: CallBridge? = null

    fun ensure(context: Context): FlutterEngine {
        FlutterEngineCache.getInstance().get(ID)?.let { return it }

        val app = context.applicationContext
        // Spawned from the main engine's group when it runs: no second cold Dart boot. The phone's
        // font (CallBridge's systemFontName) and the SIM's country (numberHome, for number keys) go
        // in with it: asking for them from Dart waited on Android's main thread, busy with the
        // ringing call, and the caller's lookup can't wait for the country.
        val font = runCatching {
            android.provider.Settings.System.getString(app.contentResolver, "current_typeface_name")
        }.getOrNull()
        com.syedarhamraza.dialer.telecom.NumberKey.attach(app)
        val home = runCatching { com.syedarhamraza.dialer.telecom.NumberKey.home() }.getOrNull()
        val engine = Engines.spawn(app, ENTRYPOINT, listOf(font.orEmpty(), home?.code.orEmpty(), home?.trunk.orEmpty()))
        bridge = CallBridge(app, engine.dartExecutor.binaryMessenger, "in_call")
        // The call screen shows carrier video as textures of this engine.
        com.syedarhamraza.dialer.telecom.VideoCalls.textures = engine.renderer
        FlutterEngineCache.getInstance().put(ID, engine)
        return engine
    }
}
