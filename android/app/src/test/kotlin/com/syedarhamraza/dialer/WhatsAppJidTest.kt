package com.syedarhamraza.dialer

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class WhatsAppJidTest {
    @Test
    fun jidGivesTheChatLinkDigits() {
        assertEquals("923001234567", ContactExtras.jidDigits("923001234567@s.whatsapp.net"))
    }

    @Test
    fun blankOrOddJidsGiveNothing() {
        assertNull(ContactExtras.jidDigits(null))
        assertNull(ContactExtras.jidDigits(""))
        assertNull(ContactExtras.jidDigits("923001234567")) // no @
        assertNull(ContactExtras.jidDigits("Message +92 300@x")) // not digits
        assertNull(ContactExtras.jidDigits("12@s.whatsapp.net")) // too short
    }
}
