package com.syedarhamraza.dialer

import android.app.Application
import android.os.SystemClock
import com.google.firebase.FirebaseApp
import io.flutter.FlutterInjector

class DialerApplication : Application() {
    override fun onCreate() {
        createdAt = SystemClock.uptimeMillis()
        super.onCreate()
        // Firebase used to start in its own content provider, on the main thread before any of our
        // code: on a cold start for a ringing call, that held up the call's banner. It starts beside
        // it now (its provider is removed in the manifest).
        firebase = Thread { runCatching { FirebaseApp.initializeApp(this) } }.apply { start() }
        // Loads Flutter's native library and snapshot in the background while Android creates the
        // first activity or service, so the engine they start waits less (as DialerInCallService
        // does for calls). A failure here (a sideload missing libflutter.so) surfaces later, where
        // the engine starts; it must never take down the process, or calls would go with it.
        runCatching { FlutterInjector.instance().flutterLoader().startInitialization(this) }
    }

    companion object {
        /** When this process's [onCreate] ran (uptime ms), for [com.syedarhamraza.dialer.telecom.CallOpenTrace]. */
        var createdAt = 0L
            private set
        private var firebase: Thread? = null

        /** Engines wait for Firebase before Dart runs: Dart's `Firebase.initializeApp` would race it and fail. */
        fun awaitFirebase() {
            runCatching { firebase?.join(2_000) }
        }
    }
}
