package com.syedarhamraza.dialer.telecom

import android.content.Context
import com.google.i18n.phonenumbers.PhoneNumberUtil

/**
 * One key for one phone number however it's written: "612 345 678" and "+34 612 345 678" (Spain),
 * "0300 1234567" and "+92 300 1234567" (Pakistan) each match. Home-country numbers key to their
 * national significant number; other countries' keep their country code ("+44…").
 * The Dart twin is `numberKey` in lib/features/recents/call_log.dart: keep the two in sync.
 */
object NumberKey {
    /** The home country's calling code ("34") and trunk prefix ("0", "8", or "" where there's none). */
    data class Home(val code: String, val trunk: String)

    /** Set by [attach]; null in JVM tests, where keys fall back to the last 10 digits. */
    @Volatile private var context: Context? = null
    @Volatile private var cached: Pair<String, Home?>? = null

    fun attach(context: Context) {
        if (this.context == null) this.context = context.applicationContext
    }

    /** The SIM's country (as [NumberDisplay] uses), or null when unknown. */
    fun home(): Home? {
        val region = NumberDisplay.homeRegion(context ?: return null)
        cached?.let { (r, home) -> if (r == region) return home }
        return homeFor(region).also { cached = region to it }
    }

    fun homeFor(region: String): Home? {
        val util = PhoneNumberUtil.getInstance()
        val code = util.getCountryCodeForRegion(region).takeIf { it != 0 } ?: return null
        return Home(code.toString(), util.getNddPrefixForRegion(region, true).orEmpty())
    }

    fun of(number: String): String = of(number, home())

    fun of(number: String, home: Home?): String {
        val digits = number.filter(Char::isDigit)
        // Unknown country: the old rule, last 10 digits (right for Pakistan and Russia).
        if (digits.isEmpty() || home == null) return digits.takeLast(10)
        val trimmed = number.trimStart()
        val international = when {
            trimmed.startsWith("+") -> digits
            digits.startsWith("00") -> digits.drop(2)
            else -> null
        }
        if (international == null) {
            // Short codes ("112", "*123#") stay as dialled.
            if (digits.length <= 6) return digits
            return if (home.trunk.isNotEmpty() && digits.startsWith(home.trunk)) digits.drop(home.trunk.length) else digits
        }
        if (!international.startsWith(home.code)) return "+$international"
        val national = international.drop(home.code.length)
        // "+92 0300 1234567": a trunk 0 written after the code. Only a 0 trunk: Russia's 8 starts real numbers (+7 800…).
        return if (home.trunk.startsWith("0") && national.startsWith(home.trunk)) national.drop(home.trunk.length) else national
    }
}
