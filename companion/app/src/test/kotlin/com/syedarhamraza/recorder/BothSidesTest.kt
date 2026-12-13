package com.syedarhamraza.recorder

import com.syedarhamraza.recorder.shell.ShellHelper
import com.syedarhamraza.recorder.shell.ShellMain
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class BothSidesTest {
    private val token = "0123456789abcdef0123456789abcdef0123456789abcdef"

    @Test
    fun theHelperAnswersOnlyItsRequestsWithTheRightToken() {
        assertEquals(ShellMain.Request.PING, ShellMain.parse("$token ping", token))
        assertEquals(ShellMain.Request.PCM, ShellMain.parse("$token pcm\r", token))
        assertEquals(ShellMain.Request.QUIT, ShellMain.parse("$token quit", token))
        assertEquals(ShellMain.Request.HIDE, ShellMain.parse("$token hide", token))
        assertEquals(ShellMain.Request.SHOW, ShellMain.parse("$token show", token))
        assertEquals(ShellMain.Request.USB_ON, ShellMain.parse("$token usb", token))
        assertEquals(ShellMain.Request.USB_OFF, ShellMain.parse("$token nousb", token))
        assertEquals(ShellMain.Request.INSTALL, ShellMain.parse("$token install 17247484", token))
        assertEquals(17_247_484L, ShellMain.size("$token install 17247484"))
    }

    @Test
    fun aFailedStartSaysWhatToFix() {
        fun p(onWifi: Boolean, wirelessOn: Boolean, canSwitch: Boolean) = ShellHelper.problem(onWifi, wirelessOn, canSwitch)
        assertEquals(ShellHelper.Problem.WIFI, p(false, true, true))
        assertEquals(ShellHelper.Problem.WIFI, p(false, false, false))
        assertEquals(ShellHelper.Problem.DEBUGGING, p(true, false, false))
        assertEquals(ShellHelper.Problem.CONNECT, p(true, false, true)) // One Recorder switches it on itself
        assertEquals(ShellHelper.Problem.CONNECT, p(true, true, false))
    }

    @Test
    fun itCarriesOneDialersVersion() {
        // build.gradle.kts reads pubspec.yaml; the old fixed 1.0.0 (1) can't come back.
        val pubspec = java.io.File("../../pubspec.yaml").readText()
        val version = Regex("(?m)^version:\\s*([^+\\s]+)\\+(\\d+)").find(pubspec)!!
        assertEquals(version.groupValues[2].toInt(), BuildConfig.VERSION_CODE)
        assert(BuildConfig.VERSION_NAME.matches(Regex(Regex.escape(version.groupValues[1]) + "(-debug)? [(][0-9a-f]+[+]?[)]"))) { BuildConfig.VERSION_NAME }
    }

    @Test
    fun onlyPureZerosCountAsABlockedSource() {
        assert(ShellMain.silent(ByteArray(8), 8))
        assert(!ShellMain.silent(byteArrayOf(0, 0, 1, 0), 4)) // one sample of line noise
        assert(ShellMain.silent(byteArrayOf(0, 0, 1, 0), 2)) // only the bytes read count
    }

    @Test
    fun twoSourcesMixIntoOneWithoutWrappingAround() {
        fun pcm(vararg samples: Int) = ByteArray(samples.size * 2).also { b ->
            samples.forEachIndexed { i, s -> b[2 * i] = s.toByte(); b[2 * i + 1] = (s shr 8).toByte() }
        }
        fun samples(b: ByteArray) = (b.indices step 2).map { ((b[it].toInt() and 0xff) or (b[it + 1].toInt() shl 8)) }
        val dst = pcm(1000, -1000, 30000, -30000, 5)
        ShellMain.mix(dst, pcm(234, -234, 10000, -10000, 0), dst.size)
        assertEquals(listOf(1234, -1234, 32767, -32768, 5), samples(dst))
    }

    @Test
    fun playbackAt16kHzStretchesToTheStreamsRate() {
        fun pcm(vararg samples: Int) = ByteArray(samples.size * 2).also { b ->
            samples.forEachIndexed { i, s -> b[2 * i] = s.toByte(); b[2 * i + 1] = (s shr 8).toByte() }
        }
        fun samples(b: ByteArray) = (b.indices step 2).map { ((b[it].toInt() and 0xff) or (b[it + 1].toInt() shl 8)) }
        val dst = ByteArray(16) // 8 samples from 2 at 3x, the rest held
        ShellMain.upsample(pcm(0, 300), 2, 3, dst, dst.size)
        assertEquals(listOf(0, 100, 200, 300, 300, 300, 300, 300), samples(dst))
        val negative = ByteArray(6)
        ShellMain.upsample(pcm(-300, 0), 2, 3, negative, negative.size)
        assertEquals(listOf(-300, -200, -100), samples(negative))
    }

    @Test
    fun theHelperDropsEverythingElse() {
        assertNull(ShellMain.parse(null, token))
        assertNull(ShellMain.parse("", token))
        assertNull(ShellMain.parse("pcm", token))
        assertNull(ShellMain.parse("wrong pcm", token))
        assertNull(ShellMain.parse("${token}x pcm", token))
        assertNull(ShellMain.parse("$token sh -c id", token))
        assertNull(ShellMain.parse("$token pcm extra", token))
        assertNull(ShellMain.parse("$token PCM", token))
        assertNull(ShellMain.parse("hide", token))
        assertNull(ShellMain.parse("$token hide adb_enabled", token))
        assertNull(ShellMain.parse("$token install", token))
        assertNull(ShellMain.parse("$token install 0", token))
        assertNull(ShellMain.parse("$token install -5", token))
        assertNull(ShellMain.parse("$token install 999999999999", token)) // over 100 MB
        assertNull(ShellMain.parse("$token install /sdcard/x.apk", token))
        assertNull(ShellMain.parse("wrong install 1000", token))
    }
}
