package com.syedarhamraza.dialer

import android.content.ContentProviderOperation
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Canvas
import android.media.RingtoneManager
import android.net.Uri
import android.provider.ContactsContract.AggregationExceptions
import android.provider.ContactsContract.CommonDataKinds.Phone
import android.provider.ContactsContract.CommonDataKinds.StructuredName
import android.provider.ContactsContract.Contacts
import android.provider.ContactsContract.Data
import android.provider.ContactsContract.RawContacts
import com.syedarhamraza.dialer.telecom.BlockRules
import java.io.ByteArrayOutputStream

/** Contact details the contacts package doesn't cover: messaging apps, linked accounts, unlink, ringtone. */
object ContactExtras {

    /**
     * A messaging app that adds rows to contacts: its "Message" row's [mime], and [link], the app's own
     * click-to-chat link that the international digits complete (opens a chat with no row at all).
     */
    data class ChatApp(val label: String, val pkg: String, val mime: String, val link: String) {
        fun linkFor(digits: String) = "$link$digits"

        /** WhatsApp's row keeps the number in its jid; Telegram's holds a user id instead. */
        val rowHasNumber get() = link.startsWith("https://wa.me/")
    }

    /** Messaging apps shown on the contact page like Samsung, and on the keypad for a typed number. */
    val APPS = listOf(
        ChatApp("WhatsApp", "com.whatsapp", "vnd.android.cursor.item/vnd.com.whatsapp.profile", "https://wa.me/"),
        ChatApp("WhatsApp Business", "com.whatsapp.w4b", "vnd.android.cursor.item/vnd.com.whatsapp.w4b.profile", "https://wa.me/"),
        // Telegram's contact sync (DrKLO/Telegram ContactsController); t.me/+<number> opens only if they let
        // others find them by number, else Telegram says so itself.
        ChatApp("Telegram", "org.telegram.messenger", "vnd.android.cursor.item/vnd.org.telegram.messenger.android.profile", "https://t.me/+"),
    )

    /**
     * Every app's video-call row for this contact (WhatsApp, Telegram, Meet...), one per app:
     * label, dataId, mimeType. Apps name these rows `...video...` (Meet's is [MEET_VIDEO]), and the
     * row's account type is the app's package. Only rows the app can open, like [messagingApps].
     */
    fun videoApps(context: Context, contactId: String): List<Map<String, Any?>> {
        val pm = context.packageManager
        val out = mutableListOf<Map<String, Any?>>()
        val seen = mutableSetOf<String>()
        context.contentResolver.query(
            Data.CONTENT_URI, arrayOf(Data._ID, Data.MIMETYPE, RawContacts.ACCOUNT_TYPE),
            "${Data.CONTACT_ID} = ? AND (${Data.MIMETYPE} LIKE '%video%' OR ${Data.MIMETYPE} = ?)",
            arrayOf(contactId, MEET_VIDEO), null,
        )?.use { c ->
            while (c.moveToNext()) {
                val pkg = c.getString(2) ?: continue
                // shortcut: a contact on one app with two numbers gets that app's first row; list each if asked.
                if (pkg in seen) continue
                val dataId = c.getLong(0)
                val mime = c.getString(1)
                val view = Intent(Intent.ACTION_VIEW).setDataAndType(ContentUris.withAppendedId(Data.CONTENT_URI, dataId), mime)
                if (pm.queryIntentActivities(view.setPackage(pkg), 0).isEmpty()) continue
                val label = runCatching { pm.getApplicationLabel(pm.getApplicationInfo(pkg, 0)).toString() }.getOrNull() ?: continue
                seen += pkg
                out += mapOf("label" to label, "dataId" to dataId, "mimeType" to mime)
            }
        }
        return out
    }

    const val MEET_VIDEO = "vnd.android.cursor.item/com.google.android.apps.tachyon.phone.meet"

    /**
     * One row per installed app with a chat entry for this contact: label, dataId, mimeType, icon (PNG).
     * When the app keeps no rows at all (WhatsApp without contacts access writes none), the row has a
     * null dataId and the chat opens by number ([openData]).
     */
    fun messagingApps(context: Context, contactId: String): List<Map<String, Any?>> {
        val out = mutableListOf<Map<String, Any?>>()
        for (app in APPS) {
            val (label, pkg, mime) = app
            val dataId = rowFor(context, contactId, mime)?.first
            if (dataId == null) {
                if (hasAnyRow(context, mime) || numberDigits(context, contactId) == null) continue
                if (pinnedLink(context, app, "1") == null) continue
            } else {
                // A synced row (Meet's, from the Google account) stays when its app is missing or disabled,
                // and tapping it opened nothing (NO_APP on vivo): show only rows the app can open.
                val view = Intent(Intent.ACTION_VIEW).setDataAndType(ContentUris.withAppendedId(Data.CONTENT_URI, dataId), mime)
                if (context.packageManager.queryIntentActivities(view.setPackage(pkg), 0).isEmpty()) continue
            }
            out += mapOf("label" to label, "dataId" to dataId, "mimeType" to mime, "icon" to appIcon(context, pkg))
        }
        return out
    }

    /** The contact's [mimeType] row now: its id and data1 (WhatsApp's jid, `<digits>@s.whatsapp.net`). */
    private fun rowFor(context: Context, contactId: String, mimeType: String): Pair<Long, String?>? =
        context.contentResolver.query(
            Data.CONTENT_URI, arrayOf(Data._ID, Data.DATA1),
            "${Data.CONTACT_ID} = ? AND ${Data.MIMETYPE} = ?", arrayOf(contactId, mimeType), null,
        )?.use { c -> if (c.moveToFirst()) c.getLong(0) to c.getString(1) else null }

    private fun hasAnyRow(context: Context, mimeType: String): Boolean =
        context.contentResolver.query(Data.CONTENT_URI, arrayOf(Data._ID), "${Data.MIMETYPE} = ?", arrayOf(mimeType), null)
            ?.use { it.moveToFirst() } == true

    /** The digits of a WhatsApp jid (`923001234567@s.whatsapp.net` → `923001234567`), else null. */
    fun jidDigits(jid: String?): String? =
        jid?.substringBefore('@', "")?.takeIf { it.length >= 6 && it.all(Char::isDigit) }

    /** The contact's first number in international digits (no +), for a chat app's link. */
    private fun numberDigits(context: Context, contactId: String): String? {
        val number = context.contentResolver.query(
            Phone.CONTENT_URI, arrayOf(Phone.NUMBER), "${Phone.CONTACT_ID} = ?", arrayOf(contactId),
            "${Phone.IS_SUPER_PRIMARY} DESC",
        )?.use { c -> if (c.moveToFirst()) c.getString(0) else null } ?: return null
        return e164Digits(context, number)
    }

    /**
     * [number] in international digits (no +), placed by the network's country, else the SIM's: no
     * country-code question. Null when it can't be placed (too short, a code, an unknown country).
     */
    fun e164Digits(context: Context, number: String): String? {
        val tm = context.getSystemService(android.telephony.TelephonyManager::class.java)
        val iso = (tm?.networkCountryIso?.takeIf { it.isNotEmpty() } ?: tm?.simCountryIso)?.uppercase()
        val e164 = iso?.let { android.telephony.PhoneNumberUtils.formatNumberToE164(number, it) }
            ?: number.takeIf { it.trim().startsWith("+") }
        return e164?.filter(Char::isDigit)?.takeIf { it.length >= 6 }
    }

    /** [app]'s chat link for [digits], pinned to the app itself (no chooser, no App Clone prompt), or null. */
    private fun pinnedLink(context: Context, app: ChatApp, digits: String): Intent? =
        pinned(context, Intent(Intent.ACTION_VIEW, Uri.parse(app.linkFor(digits))).setPackage(app.pkg))

    /** The installed chat apps that can open a chat with the typed [number]: label, pkg, icon (PNG). */
    fun chatAppsForNumber(context: Context, number: String): List<Map<String, Any?>> {
        if (e164Digits(context, number) == null) return emptyList()
        return APPS.filter { pinnedLink(context, it, "1") != null }
            .map { mapOf("label" to it.label, "pkg" to it.pkg, "icon" to appIcon(context, it.pkg)) }
    }

    /** Opens [pkg]'s chat with the typed [number] by its link; [done] says whether it opened. */
    fun openChatByNumber(context: Context, number: String, pkg: String, done: (Boolean) -> Unit) {
        val app = APPS.firstOrNull { it.pkg == pkg }
        val digits = e164Digits(context, number)
        val intent = if (app != null && digits != null) pinnedLink(context, app, digits) else null
        launchChecked(context, listOfNotNull(intent), done)
    }

    /** [intent] pinned to its activity in this user only: the clone's copy lives in another profile. */
    private fun pinned(context: Context, intent: Intent): Intent? =
        context.packageManager.queryIntentActivities(intent, 0).firstOrNull()?.activityInfo
            ?.let { Intent(intent).setClassName(it.packageName, it.name) }

    /** The activity in front, to launch from and to check that a launch took ([launchChecked]). */
    var front: java.lang.ref.WeakReference<io.flutter.embedding.android.FlutterActivity>? = null

    /**
     * Opens a contact's app row (WhatsApp's chat or video call, Telegram, Meet...) the way Contacts
     * apps do, in the app that owns it, then calls [done] with whether something opened.
     * - The row is read again now: WhatsApp rewrites its rows when it resyncs, so the page's [dataId] can be gone.
     * - WhatsApp chats open by wa.me (WhatsApp's own click-to-chat; needs no row), then by the row.
     * - Its exact activity in this user, not just its package: other apps (SHAREit) claim these links,
     *   and with vivo's App Clone the package matches the clone too, so Android asked which one.
     * - The row's launch once more when one didn't take (vivo dropped first taps).
     */
    fun openData(context: Context, contactId: String?, dataId: Long?, mimeType: String, done: (Boolean) -> Unit) {
        val row = contactId?.let { rowFor(context, it, mimeType) } ?: dataId?.let { it to null }
        val app = APPS.firstOrNull { it.mime == mimeType }
        val chatApp = app?.pkg
        val owner = chatApp ?: row?.let { (id, _) ->
            // The row's account type is its app's package (WhatsApp, Telegram, Meet...).
            context.contentResolver.query(ContentUris.withAppendedId(Data.CONTENT_URI, id), arrayOf(RawContacts.ACCOUNT_TYPE), null, null, null)
                ?.use { c -> if (c.moveToFirst()) c.getString(0) else null }
        }
        val byLink = app?.let {
            (row?.second?.takeIf { _ -> it.rowHasNumber }?.let(::jidDigits) ?: contactId?.let { id -> numberDigits(context, id) })
                ?.let { digits -> pinnedLink(context, it, digits) }
        }
        val byRow = mutableListOf<Intent>()
        if (row != null) {
            val view = Intent(Intent.ACTION_VIEW).setDataAndType(ContentUris.withAppendedId(Data.CONTENT_URI, row.first), mimeType)
            // Android's pick only when the owner can't open it itself: it would ask which WhatsApp (the clone).
            pinned(context, Intent(view).setPackage(owner))?.let { byRow += it; byRow += Intent(it) } ?: byRow.add(view)
        }
        // WhatsApp's link first (its rows go stale on resync); any other app's own row first, since
        // Telegram's opens their chat even when they hide their number, which its link can't.
        val intents = if (app?.rowHasNumber == true) listOfNotNull(byLink) + byRow else byRow + listOfNotNull(byLink)
        launchChecked(context, intents, done)
    }

    /**
     * Starts the first of [intents] from the activity in front; when that activity is back in front
     * 900 ms later (the launch was dropped, or the app's trampoline closed at once), the next one.
     * shortcut: a fixed 900 ms; a slower cold start still counts as opened since we paused (no double open).
     */
    private fun launchChecked(context: Context, intents: List<Intent>, done: (Boolean) -> Unit) {
        val intent = intents.firstOrNull()?.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK) ?: return done(false)
        val activity = front?.get()?.takeIf { it.lifecycle.currentState.isAtLeast(androidx.lifecycle.Lifecycle.State.RESUMED) }
        val started = try {
            (activity ?: context).startActivity(intent)
            true
        } catch (_: android.content.ActivityNotFoundException) {
            false
        } catch (_: SecurityException) {
            false
        }
        android.util.Log.i("OpenApp", "${intent.component ?: intent.`package` ?: "any"} ${intent.data?.scheme} started=$started left=${intents.size - 1}")
        val rest = intents.drop(1)
        if (!started) return launchChecked(context, rest, done)
        if (activity == null) return done(true)
        android.os.Handler(android.os.Looper.getMainLooper()).postDelayed({
            val back = activity.lifecycle.currentState.isAtLeast(androidx.lifecycle.Lifecycle.State.RESUMED)
            if (back && rest.isNotEmpty()) launchChecked(context, rest, done) else done(!back)
        }, 900)
    }

    /** The raw contacts (one per account) linked into this contact: id, name, account type and name. */
    fun rawContacts(context: Context, contactId: String): List<Map<String, Any?>> {
        val out = mutableListOf<Map<String, Any?>>()
        context.contentResolver.query(
            RawContacts.CONTENT_URI,
            arrayOf(RawContacts._ID, RawContacts.DISPLAY_NAME_PRIMARY, RawContacts.ACCOUNT_TYPE, RawContacts.ACCOUNT_NAME),
            "${RawContacts.CONTACT_ID} = ? AND ${RawContacts.DELETED} = 0", arrayOf(contactId), null,
        )?.use { c ->
            while (c.moveToNext()) {
                out += mapOf(
                    "id" to c.getLong(0),
                    "name" to c.getString(1),
                    "accountType" to c.getString(2),
                    "accountName" to c.getString(3),
                )
            }
        }
        return out
    }

    /** Keeps each raw contact in [rawIds] separate from every other raw contact of the same contact. */
    fun unlink(context: Context, contactId: String, rawIds: List<Long>) {
        val all = rawContacts(context, contactId).map { it["id"] as Long }
        val ops = ArrayList<ContentProviderOperation>()
        for (a in rawIds) for (b in all) {
            if (a == b) continue
            ops += ContentProviderOperation.newUpdate(AggregationExceptions.CONTENT_URI)
                .withValue(AggregationExceptions.TYPE, AggregationExceptions.TYPE_KEEP_SEPARATE)
                .withValue(AggregationExceptions.RAW_CONTACT_ID1, a)
                .withValue(AggregationExceptions.RAW_CONTACT_ID2, b)
                .build()
        }
        if (ops.isNotEmpty()) context.contentResolver.applyBatch(android.provider.ContactsContract.AUTHORITY, ops)
    }

    /**
     * Manage contacts › Merge duplicates: joins every raw contact of [contactIds] into one
     * contact, named after [nameContactId]'s name (its name row becomes the super-primary one,
     * which the aggregator prefers), and deletes the phone rows whose number ends like one of
     * [removeNumbers] (the ones left unticked).
     */
    fun merge(context: Context, contactIds: List<String>, nameContactId: String? = null, removeNumbers: List<String> = emptyList()) {
        val ordered = nameContactId?.takeIf { it in contactIds }?.let { listOf(it) + (contactIds - it) } ?: contactIds
        val nameRaws = nameContactId?.let { id -> rawContacts(context, id).map { it["id"] as Long } }.orEmpty().toSet()
        val raws = ordered.flatMap { id -> rawContacts(context, id).map { it["id"] as Long } }.distinct()
        val first = raws.firstOrNull() ?: return
        val ops = ArrayList<ContentProviderOperation>()
        for (other in raws.drop(1)) {
            ops += ContentProviderOperation.newUpdate(AggregationExceptions.CONTENT_URI)
                .withValue(AggregationExceptions.TYPE, AggregationExceptions.TYPE_KEEP_TOGETHER)
                .withValue(AggregationExceptions.RAW_CONTACT_ID1, first)
                .withValue(AggregationExceptions.RAW_CONTACT_ID2, other)
                .build()
        }
        val resolver = context.contentResolver
        if (ops.isNotEmpty()) resolver.applyBatch(android.provider.ContactsContract.AUTHORITY, ops)
        // The name and the unticked numbers: one at a time, so a row another app's account
        // protects (vivo has no is_read_only column to check first) stays without failing the merge.
        val removeKeys = removeNumbers.map(BlockRules::numberKey).filter { it.isNotEmpty() }.toSet()
        val edits = ArrayList<ContentProviderOperation>()
        resolver.query(
            Data.CONTENT_URI, arrayOf(Data._ID, Data.RAW_CONTACT_ID, Data.MIMETYPE, Phone.NUMBER),
            "${Data.RAW_CONTACT_ID} IN (${raws.joinToString(",")}) AND ${Data.MIMETYPE} IN (?, ?)",
            arrayOf(StructuredName.CONTENT_ITEM_TYPE, Phone.CONTENT_ITEM_TYPE), null,
        )?.use { c ->
            while (c.moveToNext()) {
                val row = ContentUris.withAppendedId(Data.CONTENT_URI, c.getLong(0))
                if (c.getString(2) == StructuredName.CONTENT_ITEM_TYPE) {
                    if (nameRaws.isEmpty()) continue
                    val primary = if (c.getLong(1) in nameRaws) 1 else 0
                    edits += ContentProviderOperation.newUpdate(row)
                        .withValue(Data.IS_PRIMARY, primary)
                        .withValue(Data.IS_SUPER_PRIMARY, primary)
                        .build()
                } else if (BlockRules.numberKey(c.getString(3).orEmpty()) in removeKeys) {
                    edits += ContentProviderOperation.newDelete(row).build()
                }
            }
        }
        for (op in edits) {
            runCatching { resolver.applyBatch(android.provider.ContactsContract.AUTHORITY, arrayListOf(op)) }
        }
    }

    /**
     * Where a new contact can be saved, as ColorOS offers: the phone itself (the NULL account,
     * type and name null), SIM accounts, and Google accounts. Read from the accounts contacts
     * already use plus the signed-in Google accounts; app accounts (WhatsApp, Meet) are left out.
     */
    fun contactAccounts(context: Context): List<Map<String, String?>> {
        val seen = linkedSetOf<Pair<String?, String?>>(null to null) // the phone, always first
        context.contentResolver.query(
            RawContacts.CONTENT_URI, arrayOf(RawContacts.ACCOUNT_TYPE, RawContacts.ACCOUNT_NAME),
            "${RawContacts.DELETED} = 0", null, null,
        )?.use { c -> while (c.moveToNext()) seen += c.getString(0) to c.getString(1) }
        for (a in android.accounts.AccountManager.get(context).getAccountsByType("com.google")) seen += a.type to a.name
        return seen.filter { (type, _) -> isSaveTarget(type) }.map { (type, name) -> mapOf("type" to type, "name" to name) }
    }

    /** A contact can be saved to the phone (null or an OEM local type), a SIM, or Google; not app accounts. */
    fun isSaveTarget(type: String?): Boolean {
        val t = type?.lowercase() ?: return true
        if ("sdn" in t) return false // the carrier's read-only service numbers
        return t == "com.google" || "sim" in t || "local" in t || "phone" in t
    }

    /**
     * An empty contact on the phone itself (the NULL account), which the contacts package can't
     * create; it then fills it in with update. Returns the contact id.
     */
    fun createLocalContact(context: Context): String {
        val values = ContentValues().apply {
            putNull(RawContacts.ACCOUNT_TYPE)
            putNull(RawContacts.ACCOUNT_NAME)
        }
        val raw = context.contentResolver.insert(RawContacts.CONTENT_URI, values)!!
        return context.contentResolver.query(raw, arrayOf(RawContacts.CONTACT_ID), null, null, null)!!
            .use { c -> c.moveToFirst(); c.getLong(0).toString() }
    }

    fun ringtone(context: Context, contactId: String): String? =
        context.contentResolver.query(
            ContentUris.withAppendedId(Contacts.CONTENT_URI, contactId.toLong()),
            arrayOf(Contacts.CUSTOM_RINGTONE), null, null, null,
        )?.use { c -> if (c.moveToFirst()) c.getString(0) else null }

    /** The custom ringtone's name, or null when the contact follows the system (or it's gone). */
    fun ringtoneTitle(context: Context, contactId: String): String? = ringtone(context, contactId)?.let { uri ->
        runCatching { RingtoneManager.getRingtone(context, Uri.parse(uri))?.getTitle(context) }.getOrNull()
    }

    /** Sets (or with null, clears back to the default) the contact's ringtone. */
    fun setRingtone(context: Context, contactId: String, uri: String?) {
        val values = ContentValues().apply { put(Contacts.CUSTOM_RINGTONE, uri) }
        context.contentResolver.update(ContentUris.withAppendedId(Contacts.CONTENT_URI, contactId.toLong()), values, null, null)
    }

    fun appIcon(context: Context, pkg: String): ByteArray? = runCatching {
        val drawable = context.packageManager.getApplicationIcon(pkg)
        val size = 96
        val bitmap = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
        drawable.setBounds(0, 0, size, size)
        drawable.draw(Canvas(bitmap))
        ByteArrayOutputStream().use { bitmap.compress(Bitmap.CompressFormat.PNG, 100, it); it.toByteArray() }
    }.getOrNull()
}
