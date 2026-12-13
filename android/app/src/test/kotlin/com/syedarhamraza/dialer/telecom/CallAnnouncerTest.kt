package com.syedarhamraza.dialer.telecom

import android.media.AudioDeviceInfo
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class CallAnnouncerTest {
    private fun announces(
        mode: String,
        bluetoothOn: Boolean = true,
        wiredOn: Boolean = true,
        bluetooth: Boolean = false,
        wired: Boolean = false,
        ringerNormal: Boolean = true,
        dnd: Boolean = true,
        otherCalls: Boolean = false,
    ) = CallAnnouncer.shouldAnnounce(mode, bluetoothOn, wiredOn, bluetooth, wired, ringerNormal, dnd, otherCalls)

    @Test
    fun offNeverAndAlwaysAlways() {
        assertFalse(announces("off", bluetooth = true, wired = true))
        assertTrue(announces("always"))
        assertTrue(announces("always", bluetooth = true))
    }

    @Test
    fun customNeedsATickedDeviceThatIsConnected() {
        assertFalse(announces("custom"))
        assertTrue(announces("custom", bluetooth = true))
        assertTrue(announces("custom", wired = true))
        assertFalse(announces("custom", bluetoothOn = false, bluetooth = true))
        assertFalse(announces("custom", wiredOn = false, wired = true))
        assertTrue(announces("custom", bluetoothOn = false, bluetooth = true, wired = true))
        assertFalse(announces("custom", bluetoothOn = false, wiredOn = false, bluetooth = true, wired = true))
    }

    @Test
    fun oldHeadsetSettingActsAsCustomWithBoth() {
        assertFalse(announces("headset"))
        assertTrue(announces("headset", bluetooth = true))
        assertTrue(announces("headset", wired = true))
    }

    @Test
    fun silentVibrateDndAndCallWaitingStayQuiet() {
        for (mode in listOf("always", "custom")) {
            assertFalse(announces(mode, bluetooth = true, ringerNormal = false))
            assertFalse(announces(mode, bluetooth = true, dnd = false))
            assertFalse(announces(mode, bluetooth = true, otherCalls = true))
        }
    }

    @Test
    fun deviceTypes() {
        assertTrue(CallAnnouncer.isBluetooth(AudioDeviceInfo.TYPE_BLUETOOTH_A2DP))
        assertTrue(CallAnnouncer.isBluetooth(26)) // BLE headset
        assertFalse(CallAnnouncer.isBluetooth(AudioDeviceInfo.TYPE_WIRED_HEADSET))
        assertTrue(CallAnnouncer.isWired(AudioDeviceInfo.TYPE_WIRED_HEADPHONES))
        assertTrue(CallAnnouncer.isWired(AudioDeviceInfo.TYPE_USB_HEADSET))
        assertEquals(false, CallAnnouncer.isWired(AudioDeviceInfo.TYPE_BUILTIN_SPEAKER))
    }
}
