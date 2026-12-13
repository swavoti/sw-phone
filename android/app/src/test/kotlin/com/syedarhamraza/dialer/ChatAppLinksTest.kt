package com.syedarhamraza.dialer

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class ChatAppLinksTest {
    private fun app(pkg: String) = ContactExtras.APPS.single { it.pkg == pkg }

    @Test
    fun eachAppOpensAChatByItsOwnLink() {
        assertEquals("https://wa.me/923001234567", app("com.whatsapp").linkFor("923001234567"))
        assertEquals("https://wa.me/923001234567", app("com.whatsapp.w4b").linkFor("923001234567"))
        assertEquals("https://t.me/+923001234567", app("org.telegram.messenger").linkFor("923001234567"))
    }

    @Test
    fun onlyWhatsAppRowsHoldTheNumber() {
        assertTrue(app("com.whatsapp").rowHasNumber)
        assertTrue(app("com.whatsapp.w4b").rowHasNumber)
        // Telegram's profile row holds its user id, never a phone number.
        assertFalse(app("org.telegram.messenger").rowHasNumber)
    }

    @Test
    fun telegramMatchesItsContactSyncRows() {
        assertEquals("vnd.android.cursor.item/vnd.org.telegram.messenger.android.profile", app("org.telegram.messenger").mime)
    }
}
