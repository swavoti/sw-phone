package com.syedarhamraza.recorder.shell

import android.annotation.SuppressLint
import android.app.Application
import android.content.AttributionSource
import android.content.Context
import android.content.ContextWrapper
import android.content.pm.ApplicationInfo
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioRecord
import android.media.MediaRecorder
import android.os.Build
import android.os.Looper
import android.os.Process
import java.io.File
import java.io.IOException
import java.net.InetAddress
import java.net.ServerSocket
import java.net.Socket
import java.security.MessageDigest
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import kotlin.concurrent.thread
import kotlin.system.exitProcess

/**
 * The both-sides helper. [Adb.launchHelper] starts it as Android's shell user (uid 2000) over
 * Wireless debugging, from One Recorder's own APK:
 *
 *     CLASSPATH=<base.apk> app_process /system/bin com.syedarhamraza.recorder.shell.ShellMain <port> <token> <base.apk>
 *
 * Shell may record [MediaRecorder.AudioSource.VOICE_CALL] (both sides, straight from the call),
 * which installed apps can't; where a phone gives only zeros there, [SOURCES] has the fallbacks. That's all it does: on 127.0.0.1:<port>, a connection that opens
 * with the secret token gets the call's raw PCM, and nothing else is understood. It exits when
 * One Recorder is uninstalled or updated (the APK it runs from goes away).
 *
 * Runs outside any app, so it may only use framework classes and the Kotlin standard library.
 * Its log is stderr, which [ShellHelper] points at [ShellHelper.HELPER_LOG]: no numbers or names.
 */
object ShellMain {
    const val RATE = 48_000
    private const val SHELL = "com.android.shell"
    private const val CHUNK_BYTES = 2048 // ~21 ms of 16-bit mono

    /** HIDE and SHOW switch Developer options, USB_ON and USB_OFF USB debugging, for One Recorder where it couldn't be granted WRITE_SECURE_SETTINGS. */
    /** INSTALL takes One Recorder's own update (Setup › Software update), so it installs with no prompt. */
    /** LOG answers with the helper's own log file, for One Recorder's report. */
    enum class Request { PING, PCM, QUIT, HIDE, SHOW, USB_ON, USB_OFF, INSTALL, LOG }

    private const val MAX_APK = 100L * 1024 * 1024

    /** `<token> ping|pcm|quit|hide|show|usb|nousb|log`, or `<token> install <bytes>`: anything else, or a wrong token, is dropped. */
    fun parse(line: String?, token: String): Request? {
        val parts = line?.trim()?.split(' ') ?: return null
        if (parts.size !in 2..3 || !MessageDigest.isEqual(parts[0].toByteArray(), token.toByteArray())) return null
        if (parts.size == 3) return Request.INSTALL.takeIf { parts[1] == "install" && size(line) != null }
        return when (parts[1]) {
            "ping" -> Request.PING
            "pcm" -> Request.PCM
            "quit" -> Request.QUIT
            "hide" -> Request.HIDE
            "show" -> Request.SHOW
            "usb" -> Request.USB_ON
            "nousb" -> Request.USB_OFF
            "log" -> Request.LOG
            else -> null
        }
    }

    /** An install request's APK size. */
    fun size(line: String) = line.trim().split(' ').getOrNull(2)?.toLongOrNull()?.takeIf { it in 1..MAX_APK }

    @JvmStatic
    fun main(args: Array<String>) {
        val port = args.getOrNull(0)?.toIntOrNull() ?: return
        val token = args.getOrNull(1)?.takeIf { it.length >= 32 } ?: return
        val apk = args.getOrNull(2)?.let(::File) ?: return
        Thread.setDefaultUncaughtExceptionHandler { _, e ->
            log("crash: ${e.stackTraceToString()}")
            exitProcess(1)
        }
        log("started: Android ${Build.VERSION.RELEASE} (SDK ${Build.VERSION.SDK_INT}), pid ${Process.myPid()}")
        leaveAdbdCgroup()
        val server = try {
            ServerSocket(port, 4, InetAddress.getLoopbackAddress())
        } catch (e: IOException) {
            log("port taken: $e")
            return // One Recorder picks another and starts it again
        }
        thread(isDaemon = true) {
            while (apk.exists()) Thread.sleep(10_000)
            log("quit: One Recorder was updated or removed")
            exitProcess(0)
        }
        val context = shellContext()
        if (context == null) log("no shell context: recording uses the plain audio path")
        while (true) {
            val socket = try { server.accept() } catch (_: IOException) { continue }
            // After an update the old APK is gone: quit now, so One Recorder's ping fails and it starts the new one.
            if (!apk.exists()) {
                log("quit: APK gone")
                exitProcess(0)
            }
            thread { serve(socket, token, context) }
        }
    }

    /**
     * When Developer options, USB or Wireless debugging go off, init stops adbd and kills every
     * process in its cgroup; setsid doesn't change the cgroup, so the helper moves to the root
     * ones (as Shizuku's starter does). Paths a phone lacks or refuses are skipped.
     */
    private fun leaveAdbdCgroup() {
        val pid = Process.myPid().toString()
        for (group in listOf("/acct", "/sys/fs/cgroup", "/dev/cg2_bpf", "/dev/memcg/apps")) {
            runCatching { File(group, "cgroup.procs").writeText(pid) }
        }
    }

    private fun serve(socket: Socket, token: String, context: Context?) = socket.use {
        it.soTimeout = 2000 // for the request line only
        val line = readLine(it)
        val request = parse(line, token)
        if (request == null) log("refused a request")
        when (request) {
            Request.INSTALL -> install(it, size(line!!)!!)
            Request.PING -> it.getOutputStream().write("ok\n".toByteArray())
            Request.PCM -> {
                it.soTimeout = 0
                stream(it, context)
            }
            Request.QUIT -> log("quit: asked to").also { exitProcess(0) }
            // Debugging stays on: some phones restart adbd when it goes off, which would end the helper.
            Request.HIDE -> if (settings("development_settings_enabled", 0).also { done -> log("hide: $done") }) ok(it)
            Request.SHOW -> if (settings("development_settings_enabled", 1).also { done -> log("show: $done") }) ok(it)
            Request.USB_ON -> if (settings("adb_enabled", 1).also { done -> log("USB debugging on: $done") }) ok(it)
            Request.USB_OFF -> if (settings("adb_enabled", 0).also { done -> log("USB debugging off: $done") }) ok(it)
            Request.LOG -> it.getOutputStream().write(runCatching { File(LOG_PATH).readBytes() }.getOrDefault(ByteArray(0)))
            null -> {}
        }
    }

    /** Where ShellHelper sends stderr; read back for Request.LOG. */
    const val LOG_PATH = "/data/local/tmp/one-recorder.log"

    private fun log(message: String) =
        System.err.println("${SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US).format(Date())} H $message")

    private fun ok(socket: Socket) = socket.getOutputStream().write("ok\n".toByteArray())

    /**
     * `pm install` from the socket, as shell: no install prompt. Android only lets it replace One
     * Recorder with an APK signed by the same key. Installing ends One Recorder's process, so it
     * rarely reads the ok; the new version starts the helper again (MY_PACKAGE_REPLACED).
     */
    private fun install(socket: Socket, size: Long) {
        socket.soTimeout = 30_000
        val pm = try {
            ProcessBuilder("/system/bin/pm", "install", "-r", "-S", size.toString()).redirectErrorStream(true).start()
        } catch (e: IOException) {
            log("install: pm didn't start: $e")
            return
        }
        try {
            pm.outputStream.use { out ->
                val input = socket.getInputStream()
                val buffer = ByteArray(64 * 1024)
                var left = size
                while (left > 0) {
                    val n = input.read(buffer, 0, minOf(buffer.size.toLong(), left).toInt())
                    if (n < 0) throw IOException("short")
                    out.write(buffer, 0, n)
                    left -= n
                }
            }
            val result = pm.inputStream.bufferedReader().readText()
            val done = pm.waitFor() == 0 && "Success" in result
            log("install: ${if (done) "done" else result.trim().take(200)}")
            if (done) ok(socket)
        } catch (e: IOException) {
            log("install failed: $e")
            pm.destroy()
        }
    }

    /** Shell holds WRITE_SECURE_SETTINGS; `settings` runs as this process's uid. */
    private fun settings(key: String, value: Int) = runCatching {
        ProcessBuilder("/system/bin/settings", "put", "global", key, value.toString()).start().waitFor() == 0
    }.getOrDefault(false)

    private fun readLine(socket: Socket): String? = try {
        val input = socket.getInputStream()
        val line = StringBuilder()
        while (line.length < 256) {
            val b = input.read()
            if (b < 0 || b == '\n'.code) break
            line.append(b.toChar())
        }
        line.toString()
    } catch (_: IOException) {
        null
    }

    /**
     * Where the call's audio is read from, tried in order. Some phones hand shell nothing but zeros
     * from [MediaRecorder.AudioSource.VOICE_CALL]. The alternatives follow ShizuCallRecorder by kitsumed
     * (GPL-3.0, github.com/kitsumed/ShizuCallRecorder), which offers these sources and detects a silenced capture:
     * the two directions apart, then the microphone with the far side, which at worst keeps your voice.
     */
    private val SOURCES = listOf(
        "voice call" to listOf(MediaRecorder.AudioSource.VOICE_CALL),
        "uplink+downlink" to listOf(MediaRecorder.AudioSource.VOICE_UPLINK, MediaRecorder.AudioSource.VOICE_DOWNLINK),
        "mic+playback" to listOf(MediaRecorder.AudioSource.MIC, PLAYBACK),
        "mic+downlink" to listOf(MediaRecorder.AudioSource.MIC, MediaRecorder.AudioSource.VOICE_DOWNLINK),
    )

    /**
     * Not an Android source: the far side as the phone plays it, caught in its mixer through a
     * loopback audio policy ([openPlayback]). Reaches calls the modem doesn't carry (Wi-Fi calling on
     * some phones, internet calls); shell may capture voice playback this way from Android 14.
     */
    private const val PLAYBACK = -1

    /** An internet call's audio mode: start at [PLAYBACK], since the call sources carry nothing then. */
    private fun firstSource(context: Context?): Int {
        val mode = context?.getSystemService(AudioManager::class.java)?.mode ?: return 0
        val internet = mode == AudioManager.MODE_IN_COMMUNICATION ||
            (Build.VERSION.SDK_INT >= 33 && mode == AudioManager.MODE_COMMUNICATION_REDIRECT)
        if (!internet) return 0
        log("audio mode: internet call")
        return SOURCES.indexOfFirst { PLAYBACK in it.second }
    }

    /** The audio policy behind each [PLAYBACK] recording, unregistered with it. */
    private val policies = java.util.concurrent.ConcurrentHashMap<AudioRecord, Any>()

    /**
     * A recording of what's played for voice calls, through hidden AudioPolicy APIs (needs shell's
     * MODIFY_AUDIO_ROUTING and CAPTURE_VOICE_COMMUNICATION_OUTPUT, Android 14+, and the shell context).
     * Loopback-render keeps it playing in the earpiece. The AudioPolicy steps follow scrcpy's
     * AudioPlaybackCapture (Apache-2.0, github.com/Genymobile/scrcpy); capturing voice-communication
     * playback for calls (the usage rule and voiceCommunicationCaptureAllowed) follows ShizuCallRecorder
     * by kitsumed (GPL-3.0, github.com/kitsumed/ShizuCallRecorder).
     */
    @SuppressLint("PrivateApi", "DiscouragedPrivateApi")
    private fun openPlayback(context: Context?): AudioRecord? {
        if (Build.VERSION.SDK_INT < 34 || context == null) return null
        var policy: Any? = null
        return try {
            val ruleClass = Class.forName("android.media.audiopolicy.AudioMixingRule")
            val ruleBuilderClass = Class.forName("android.media.audiopolicy.AudioMixingRule\$Builder")
            val ruleBuilder = ruleBuilderClass.getConstructor().newInstance()
            ruleBuilderClass.getMethod("setTargetMixRole", Int::class.javaPrimitiveType)
                .invoke(ruleBuilder, ruleClass.getField("MIX_ROLE_PLAYERS").getInt(null))
            ruleBuilderClass.getMethod("addMixRule", Int::class.javaPrimitiveType, Any::class.java).invoke(
                ruleBuilder, ruleClass.getField("RULE_MATCH_ATTRIBUTE_USAGE").getInt(null),
                AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_VOICE_COMMUNICATION).build(),
            )
            ruleBuilderClass.getMethod("voiceCommunicationCaptureAllowed", Boolean::class.javaPrimitiveType).invoke(ruleBuilder, true)
            ruleBuilderClass.getMethod("allowPrivilegedPlaybackCapture", Boolean::class.javaPrimitiveType).invoke(ruleBuilder, true)
            val rule = ruleBuilderClass.getMethod("build").invoke(ruleBuilder)

            val mixClass = Class.forName("android.media.audiopolicy.AudioMix")
            val mixBuilderClass = Class.forName("android.media.audiopolicy.AudioMix\$Builder")
            val mixBuilder = mixBuilderClass.getConstructor(ruleClass).newInstance(rule)
            mixBuilderClass.getMethod("setFormat", AudioFormat::class.java).invoke(
                mixBuilder,
                AudioFormat.Builder().setSampleRate(PLAYBACK_RATE).setChannelMask(AudioFormat.CHANNEL_IN_MONO)
                    .setEncoding(AudioFormat.ENCODING_PCM_16BIT).build(),
            )
            mixBuilderClass.getMethod("setRouteFlags", Int::class.javaPrimitiveType)
                .invoke(mixBuilder, mixClass.getField("ROUTE_FLAG_LOOP_BACK_RENDER").getInt(null))
            val mix = mixBuilderClass.getMethod("build").invoke(mixBuilder)

            val policyClass = Class.forName("android.media.audiopolicy.AudioPolicy")
            val policyBuilderClass = Class.forName("android.media.audiopolicy.AudioPolicy\$Builder")
            val policyBuilder = policyBuilderClass.getConstructor(Context::class.java).newInstance(context)
            policyBuilderClass.getMethod("addMix", mixClass).invoke(policyBuilder, mix)
            policy = policyBuilderClass.getMethod("build").invoke(policyBuilder)
            val result = AudioManager::class.java.getDeclaredMethod("registerAudioPolicyStatic", policyClass)
                .apply { isAccessible = true }.invoke(null, policy) as Int
            if (result != 0) {
                policy = null // never registered
                return log("playback: audio policy refused ($result)").let { null }
            }
            val record = policyClass.getMethod("createAudioRecordSink", mixClass).invoke(policy, mix) as AudioRecord?
                ?: return log("playback: no recording from the policy").let { unregister(policy); null }
            record.startRecording()
            if (record.recordingState != AudioRecord.RECORDSTATE_RECORDING) {
                record.release()
                unregister(policy)
                return log("playback: not recording").let { null }
            }
            policies[record] = policy!!
            record
        } catch (e: Throwable) {
            policy?.let(::unregister)
            val cause = generateSequence(e) { it.cause }.last()
            log("playback: $cause")
            null
        }
    }

    @SuppressLint("PrivateApi", "DiscouragedPrivateApi")
    private fun unregister(policy: Any) {
        runCatching {
            AudioManager::class.java.getDeclaredMethod("unregisterAudioPolicyAsyncStatic", Class.forName("android.media.audiopolicy.AudioPolicy"))
                .apply { isAccessible = true }.invoke(null, policy)
        }.onFailure { log("playback: unregister failed: $it") }
    }

    private fun releaseRecord(record: AudioRecord) {
        runCatching { record.stop() }
        record.release()
        policies.remove(record)?.let(::unregister)
    }

    /** Pure zeros this long from the start mean the source is blocked: a real line always has some noise. */
    private const val SILENT_BYTES = RATE * 2 * 3

    /** Every 16-bit little-endian sample in [buffer]'s first [n] bytes is exactly zero. */
    fun silent(buffer: ByteArray, n: Int): Boolean {
        for (i in 0 until n) if (buffer[i].toInt() != 0) return false
        return true
    }

    /** Adds [src]'s first [n] bytes of 16-bit little-endian samples into [dst], clipped at full scale. */
    fun mix(dst: ByteArray, src: ByteArray, n: Int) {
        var i = 0
        while (i + 1 < n) {
            val a = (dst[i].toInt() and 0xff) or (dst[i + 1].toInt() shl 8)
            val b = (src[i].toInt() and 0xff) or (src[i + 1].toInt() shl 8)
            val sum = (a + b).coerceIn(Short.MIN_VALUE.toInt(), Short.MAX_VALUE.toInt())
            dst[i] = sum.toByte()
            dst[i + 1] = (sum shr 8).toByte()
            i += 2
        }
    }

    /** One or two recordings read as one mono stream. */
    /** Privileged playback capture is capped at 16 kHz; [Capture] stretches it to [RATE]. */
    private const val PLAYBACK_RATE = 16_000

    /**
     * [samples] 16-bit little-endian samples of [src], each stretched to [factor] in [dst] by straight
     * lines to the next one (the last is held), up to [dstBytes] bytes.
     */
    fun upsample(src: ByteArray, samples: Int, factor: Int, dst: ByteArray, dstBytes: Int) {
        fun at(i: Int) = ((src[2 * i].toInt() and 0xff) or (src[2 * i + 1].toInt() shl 8))
        for (o in 0 until dstBytes / 2) {
            val i = o / factor
            val v = when {
                samples == 0 -> 0
                i >= samples - 1 -> at(samples - 1)
                else -> at(i) + (at(i + 1) - at(i)) * (o % factor) / factor
            }
            dst[2 * o] = v.toByte()
            dst[2 * o + 1] = (v shr 8).toByte()
        }
    }

    /** One or two recordings read as one mono stream at [RATE]; the first runs at [RATE]. */
    private class Capture(val name: String, private val records: List<AudioRecord>) {
        private val extra = ByteArray(CHUNK_BYTES)
        private val slow = ByteArray(CHUNK_BYTES)

        /** Bytes read into [buffer], or a negative AudioRecord error. */
        fun read(buffer: ByteArray): Int {
            val n = records[0].read(buffer, 0, buffer.size)
            if (n <= 0) return n
            for (record in records.drop(1)) {
                val factor = RATE / record.sampleRate
                if (factor > 1) {
                    val m = record.read(slow, 0, n / 2 / factor * 2)
                    if (m <= 0) continue
                    upsample(slow, m / 2, factor, extra, n)
                    mix(buffer, extra, n)
                } else {
                    val m = record.read(extra, 0, n)
                    if (m > 0) mix(buffer, extra, m)
                }
            }
            return n
        }

        fun release() = records.forEach(::releaseRecord)
    }

    /** The first source from [from] that opens, tried with the shell context and then without. */
    private fun capture(context: Context?, from: Int): Pair<Int, Capture>? {
        for (i in from until SOURCES.size) {
            val (name, sources) = SOURCES[i]
            val records = mutableListOf<AudioRecord>()
            for (source in sources) {
                // A phone whose audio refuses the shell context still records on the plain path.
                val record = if (source == PLAYBACK) openPlayback(context)
                    else open(source, context) ?: context?.let { log("$name: retrying without the shell context"); open(source, null) }
                if (record == null) break
                records += record
            }
            if (records.size == sources.size) return i to Capture(name, records).also { log("source: $name") }
            records.forEach(::releaseRecord)
        }
        return null
    }

    /** One status byte (1 recording, 0 refused), then 48 kHz 16-bit mono little-endian PCM until One Recorder hangs up. */
    private fun stream(socket: Socket, context: Context?) {
        val out = socket.getOutputStream()
        var (index, capture) = capture(context, firstSource(context)) ?: run {
            log("recording refused")
            out.write(0)
            return
        }
        try {
            out.write(1)
            log("recording")
            val buffer = ByteArray(CHUNK_BYTES)
            // Zeros since this source opened; null once it has given real audio, or no other source is left.
            var zeros: Int? = if (index < SOURCES.lastIndex) 0 else null
            while (true) {
                val n = capture.read(buffer)
                if (n < 0) {
                    log("audio read error $n")
                    break
                }
                if (n == 0) continue
                out.write(buffer, 0, n)
                val z = zeros ?: continue
                zeros = if (!silent(buffer, n)) null else z + n
                if ((zeros ?: 0) < SILENT_BYTES) continue
                val next = capture(context, index + 1)
                if (next == null) {
                    log("${capture.name} silent, no other source opened")
                    zeros = null
                    continue
                }
                log("${capture.name} silent for 3 s: switching")
                capture.release()
                index = next.first
                capture = next.second
                zeros = if (index < SOURCES.lastIndex) 0 else null
            }
        } catch (_: IOException) {
            // One Recorder closed the connection: the recording is over.
        } finally {
            log("recording ended")
            capture.release()
        }
    }

    @SuppressLint("MissingPermission") // the shell user holds RECORD_AUDIO and CAPTURE_AUDIO_OUTPUT
    private fun open(source: Int, context: Context?): AudioRecord? {
        val min = AudioRecord.getMinBufferSize(RATE, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT)
        if (min <= 0) return log("no buffer size: $min").let { null }
        val record = try {
            AudioRecord.Builder()
                .setAudioSource(source)
                .setAudioFormat(
                    AudioFormat.Builder().setSampleRate(RATE).setChannelMask(AudioFormat.CHANNEL_IN_MONO)
                        .setEncoding(AudioFormat.ENCODING_PCM_16BIT).build(),
                )
                .setBufferSizeInBytes(maxOf(min, CHUNK_BYTES * 4))
                .apply { if (context != null && Build.VERSION.SDK_INT >= 31) setContext(context) }
                .build()
        } catch (e: Exception) {
            return log("AudioRecord refused: $e").let { null }
        }
        if (record.state != AudioRecord.STATE_INITIALIZED) return log("AudioRecord not initialized").let { record.release(); null }
        try {
            record.startRecording()
        } catch (e: Exception) {
            return log("startRecording refused: $e").let { record.release(); null }
        }
        if (record.recordingState != AudioRecord.RECORDSTATE_RECORDING) {
            return log("not recording (state ${record.recordingState}): another app may hold the call audio").let { record.release(); null }
        }
        return record
    }

    /**
     * A context that says it's the shell app, so the audio system attributes the recording to
     * com.android.shell (whose uid this is). Adapted from scrcpy's FakeContext and Workarounds
     * (Apache-2.0, github.com/Genymobile/scrcpy), which record audio from app_process the same way.
     * The system-thread flag and ConfigurationController came to us through ShizuCallRecorder by
     * kitsumed (GPL-3.0, github.com/kitsumed/ShizuCallRecorder), whose ShellWorkarounds apply them from scrcpy.
     */
    // BlockedPrivateApi is the app's targetSdk rule; app_process as shell has no targetSdk, so nothing blocks these here.
    @SuppressLint("PrivateApi", "DiscouragedPrivateApi", "BlockedPrivateApi")
    private fun shellContext(): Context? = runCatching {
        Looper.prepareMainLooper()
        val activityThreadClass = Class.forName("android.app.ActivityThread")
        val activityThread = activityThreadClass.getDeclaredConstructor().apply { isAccessible = true }.newInstance()
        activityThreadClass.getDeclaredField("sCurrentActivityThread").apply { isAccessible = true }.set(null, activityThread)
        // A system thread, as scrcpy's Workarounds make it: system paths skip app-only checks for it.
        runCatching { activityThreadClass.getDeclaredField("mSystemThread").apply { isAccessible = true }.setBoolean(activityThread, true) }
        // Android 12+ reads ActivityThread's ConfigurationController while making the system context;
        // left null it throws there (seen on a Galaxy S25, Android 17).
        runCatching {
            val controllerClass = Class.forName("android.app.ConfigurationController")
            val controller = controllerClass.getDeclaredConstructor(Class.forName("android.app.ActivityThreadInternal"))
                .apply { isAccessible = true }.newInstance(activityThread)
            activityThreadClass.getDeclaredField("mConfigurationController").apply { isAccessible = true }.set(activityThread, controller)
        }.onFailure { log("configuration controller: $it") }
        // Some audio policy paths read the current app's ApplicationInfo.
        runCatching {
            val bindClass = Class.forName("android.app.ActivityThread\$AppBindData")
            val bind = bindClass.getDeclaredConstructor().apply { isAccessible = true }.newInstance()
            bindClass.getDeclaredField("appInfo").apply { isAccessible = true }.set(bind, ApplicationInfo().apply { packageName = SHELL })
            activityThreadClass.getDeclaredField("mBoundApplication").apply { isAccessible = true }.set(activityThread, bind)
        }
        val system = activityThreadClass.getDeclaredMethod("getSystemContext").invoke(activityThread) as Context
        val shell = ShellContext(system)
        runCatching {
            val app = Application()
            ContextWrapper::class.java.getDeclaredMethod("attachBaseContext", Context::class.java)
                .apply { isAccessible = true }.invoke(app, shell)
            activityThreadClass.getDeclaredField("mInitialApplication").apply { isAccessible = true }.set(activityThread, app)
        }
        shell
    }.onFailure { e ->
        // Reflection wraps the real error: log the innermost cause and where it came from.
        val cause = generateSequence(e) { it.cause }.last()
        log("shell context: $cause at ${cause.stackTrace.take(3).joinToString(" < ")}")
    }.getOrNull()

    private class ShellContext(base: Context) : ContextWrapper(base) {
        override fun getPackageName() = SHELL
        override fun getOpPackageName() = SHELL
        override fun getApplicationContext(): Context = this

        // Only Android 12+ asks for it, and the helper only runs there (ShellHelper.supported).
        @SuppressLint("NewApi")
        override fun getAttributionSource(): AttributionSource =
            AttributionSource.Builder(Process.myUid()).setPackageName(SHELL).build()
    }
}
