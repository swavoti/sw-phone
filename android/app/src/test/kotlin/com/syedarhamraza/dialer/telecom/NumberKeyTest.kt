package com.syedarhamraza.dialer.telecom

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotEquals
import org.junit.Test

/** Mirrors test/call_log_test.dart's numberKey cases: the two must agree. */
class NumberKeyTest {
    private val spain = NumberKey.homeFor("ES")
    private val pakistan = NumberKey.homeFor("PK")
    private val russia = NumberKey.homeFor("RU")

    @Test
    fun homeComesFromLibphonenumber() {
        assertEquals(NumberKey.Home("34", ""), spain)
        assertEquals(NumberKey.Home("92", "0"), pakistan)
        assertEquals(NumberKey.Home("7", "8"), russia)
    }

    @Test
    fun spainMatchesWithAndWithoutCountryCode() {
        assertEquals("612345678", NumberKey.of("612 345 678", spain))
        assertEquals("612345678", NumberKey.of("+34 612 345 678", spain))
        assertEquals("612345678", NumberKey.of("0034 612345678", spain))
        assertNotEquals(NumberKey.of("+34 612 345 678", spain), NumberKey.of("+33 612 345 678", spain))
    }

    @Test
    fun pakistanMatchesAsBefore() {
        assertEquals("3001234567", NumberKey.of("0300 1234567", pakistan))
        assertEquals("3001234567", NumberKey.of("+92 300 1234567", pakistan))
        assertEquals("3001234567", NumberKey.of("+92 0300 1234567", pakistan))
    }

    @Test
    fun russiaTrunkEight() {
        assertEquals(NumberKey.of("+7 912 345 67 89", russia), NumberKey.of("8 912 345 67 89", russia))
        assertEquals("8001234567", NumberKey.of("+7 800 123 45 67", russia))
    }

    @Test
    fun foreignShortAndHidden() {
        assertEquals("+442079460000", NumberKey.of("+44 20 7946 0000", spain))
        assertEquals("112", NumberKey.of("112", pakistan))
        assertEquals("123", NumberKey.of("*123#", pakistan))
        assertEquals("", NumberKey.of("", pakistan))
    }

    @Test
    fun unknownCountryKeepsLastTenDigits() {
        assertEquals("3001234567", NumberKey.of("+92 300 1234567", null))
    }
}
