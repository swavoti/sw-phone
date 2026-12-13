package com.syedarhamraza.dialer

import android.telecom.Call
import com.syedarhamraza.dialer.telecom.proximityWanted
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class ProximityRuleTest {
    private val active = listOf(Call.STATE_ACTIVE)
    private val ringing = listOf(Call.STATE_RINGING)

    @Test
    fun liveCallOnEarpieceTurnsTheScreenOff() {
        assertTrue(proximityWanted(true, true, active, pocketGuard = false))
        assertTrue(proximityWanted(true, true, listOf(Call.STATE_DIALING), pocketGuard = false))
    }

    @Test
    fun speakerBluetoothOrWiredHeadsetKeepTheScreenOn() {
        assertFalse(proximityWanted(true, false, active, pocketGuard = false))
        assertFalse(proximityWanted(true, false, ringing, pocketGuard = true))
    }

    @Test
    fun settingOffKeepsTheScreenOn() {
        assertFalse(proximityWanted(false, true, active, pocketGuard = true))
    }

    @Test
    fun ringingOnlyAsPocketGuard() {
        assertFalse(proximityWanted(true, true, ringing, pocketGuard = false))
        assertTrue(proximityWanted(true, true, ringing, pocketGuard = true))
        // Call waiting at the ear: the screen was off, so it stays off.
        assertTrue(proximityWanted(true, true, active + ringing, pocketGuard = true))
    }

    @Test
    fun heldOrNoCallKeepsTheScreenOn() {
        assertFalse(proximityWanted(true, true, listOf(Call.STATE_HOLDING), pocketGuard = false))
        assertFalse(proximityWanted(true, true, emptyList(), pocketGuard = true))
    }
}
