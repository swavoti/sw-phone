package com.syedarhamraza.dialer

import android.content.ComponentCallbacks2
import android.content.Context
import android.content.res.Configuration
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.FlutterEngineGroup
import io.flutter.embedding.engine.dart.DartExecutor

/**
 * The group both engines are spawned from: the second one shares the first one's Dart snapshot,
 * GPU context and fonts, so it starts faster and costs far less memory.
 */
object Engines {
    private var group: FlutterEngineGroup? = null

    /** Runs [entrypoint] (`main` when null) in a new engine of the shared group, passing it [args]. */
    fun spawn(context: Context, entrypoint: String? = null, args: List<String>? = null): FlutterEngine {
        DialerApplication.awaitFirebase()
        val app = context.applicationContext
        val group = group ?: FlutterEngineGroup(app).also { group = it }
        // Built only after the group exists: its constructor initializes the Flutter loader, which a
        // DartEntrypoint needs (in a fresh process, before any engine, it throws).
        val dart = if (entrypoint == null) {
            DartExecutor.DartEntrypoint.createDefault()
        } else {
            DartExecutor.DartEntrypoint(FlutterInjector.instance().flutterLoader().findAppBundlePath(), entrypoint)
        }
        return group.createAndRunEngine(FlutterEngineGroup.Options(app).setDartEntrypoint(dart).setDartEntrypointArgs(args))
    }
}

/**
 * The main UI's engine, kept running after [MainActivity] is destroyed: while the process lives
 * (a default dialer's often does), reopening the app attaches to it instead of booting Dart again,
 * which was Play's slow warm starts.
 */
object MainEngine {
    const val ID = "main"

    /** Lives as long as the engine: the Dart side subscribes to its call-state stream only once. */
    var bridge: CallBridge? = null
        private set

    /** Whether an activity is showing the engine; a detached engine can be let go under memory pressure. */
    var attached = false

    val running: Boolean get() = FlutterEngineCache.getInstance().contains(ID)

    fun ensure(context: Context): FlutterEngine {
        FlutterEngineCache.getInstance().get(ID)?.let { return it }
        val app = context.applicationContext
        StartupTrace.mark("engine_start")
        val engine = Engines.spawn(app)
        StartupTrace.mark("engine_ready")
        bridge = CallBridge(app, engine.dartExecutor.binaryMessenger)
        FlutterEngineCache.getInstance().put(ID, engine)
        watchMemory(app)
        return engine
    }

    private var watching = false

    private fun watchMemory(app: Context) {
        if (watching) return
        watching = true
        app.registerComponentCallbacks(object : ComponentCallbacks2 {
            @Suppress("DEPRECATION") // TRIM_MEMORY_MODERATE: only Android 13 and older send it
            override fun onTrimMemory(level: Int) {
                // shortcut: only on real memory pressure (pre-Android 14 levels); Android 14+ kills the process instead.
                if (level >= ComponentCallbacks2.TRIM_MEMORY_MODERATE && !attached) release()
            }

            override fun onConfigurationChanged(newConfig: Configuration) = Unit

            @Deprecated("Deprecated in Java")
            override fun onLowMemory() = Unit
        })
    }

    private fun release() {
        val engine = FlutterEngineCache.getInstance().get(ID) ?: return
        bridge?.dispose()
        bridge = null
        FlutterEngineCache.getInstance().remove(ID)
        engine.destroy()
    }
}
