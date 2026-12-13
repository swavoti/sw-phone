# One Dialer — Privacy Policy

_Last updated: 11 December 2026_

One Dialer is a phone app for Android made by Syed Arham Raza. This policy explains what the app accesses, what it does with it, and what leaves your phone.

## In short

- One Dialer has **no account and no servers**.
- **Your calls, call history and contacts never leave your phone.**
- What does leave it: crash reports, usage statistics and slowdown reports, sent to **Google's Firebase** so bugs can be found and fixed. None of them include phone numbers, contact names, call history or messages.
- **No ads**, and the app doesn't use your advertising ID.
- One Dialer is **open source**, so anyone can check all of this in its code.

## Who is responsible

One Dialer is made by Syed Arham Raza, an independent developer, who is responsible for the data described here. For any question about it, write to arhamraza399@gmail.com.

## What One Dialer accesses, and why

When you make One Dialer your default phone app, Android gives it access to:

| Data | Used for |
| --- | --- |
| **Phone** (calls, SIM cards) | Making, answering, holding and ending calls; choosing which SIM to call from |
| **Call history** | Showing Recents, missed calls and blocked calls; deleting calls you choose to delete |
| **Contacts** | Showing names and photos for calls, contact search, favourites and speed dial; importing contacts from your SIM card or a .vcf file you pick, exporting them to a .vcf you share, and merging duplicates (Manage contacts) |
| **Notifications** | Showing incoming, ongoing and missed calls |
| **Nearby devices** (Bluetooth) | Showing the names of your connected Bluetooth devices (a watch, earbuds) so you can pick which one a call uses; nothing is sent anywhere |
| **Camera** (only if you allow it) | Carrier video calls: showing the other person your camera while a video call is on screen. The camera is off at all other times, and the app asks for it only when you start, answer or switch to a video call. The video goes to the other person through your carrier's network, like any carrier video call; One Dialer never records, stores or uploads it |
| **Blocked numbers** | Blocking and unblocking numbers you choose |
| **Do Not Disturb access** (only if you allow it) | VIP calls: letting calls from the contacts you mark as VIPs, or your favourites, ring while the phone is on Silent or Vibrate, then putting the sound back as it was. The app asks for it only when you turn on VIP calls |
| **Fingerprint, face or screen lock** (only if you turn it on) | App lock and the private vault: unlocking them with your phone's own fingerprint, face, PIN, pattern or password prompt. Android checks it; One Dialer never sees your fingerprint, face or PIN |
| **Internet** | Only for the reports, release notes and Google Play features described under [Google services the app uses](#google-services-the-app-uses) |

One Dialer has no permission to use your microphone, read your messages or see your location. The sound of a call is carried by Android and your carrier, not by the app.

## What stays on your phone

**Your calls, call history and contacts never leave your phone.** One Dialer doesn't sell, share or upload any of this data. Settings you choose in the app (speed dial, blocking rules, quick decline messages, the SIM to use for a contact), call notes and the photos you pick for call backgrounds are stored only on your phone, apart from the backups described below.

**Private vault.** Contacts you move to the private vault are taken out of Android's contacts, so other apps no longer see them, and their calls are moved out of Android's call log. They're kept in one file on your phone, encrypted with a key that Android's Keystore holds for One Dialer. That file is never included in any backup, so clearing the app's data or uninstalling it deletes the vault for good: take contacts out of the vault first if you want to keep them.

**Announce incoming calls.** If you turn this on, the caller's name is read aloud by your phone's own text-to-speech engine. Which engine that is, and whether it works offline, is set in your phone's settings.

## Backups

If you have turned on your phone's own backup (Google's, or your phone maker's), Android includes One Dialer's settings, call notes and call backgrounds in it, so they come back when you reinstall the app or move to a new phone. That backup belongs to your Google or phone-maker account; One Dialer never sees or controls it.

Settings › Back up & restore saves the same data, including the photos you picked for call backgrounds, to one file on your phone's storage, "One Dialer backup.zip" in a "One Dialer" folder inside a folder you pick (the page shows its full path), and Restore reads a backup back. If you turn on Auto backup, the app replaces that same file every day, 3 days, week or month, whichever you choose, when you open the app or a call ends. The file stays where it is if you uninstall One Dialer. One Dialer never uploads it, but other apps that can read that folder (a file manager, or a cloud sync app you set up for it) can.

Neither backup includes the private vault.

## When you choose to share something

These happen only when you tap them, and go only where you send them:

- **Decline with SMS** sends the text you pick as an SMS to the caller, through your carrier.
- **Chat buttons** on a contact open WhatsApp, WhatsApp Business or Telegram with that number. From there, that app's own privacy policy applies.
- **Sharing a contact** (as a .vcf file, as text or as a QR code) hands it to the app you pick in Android's share menu.

## Google services the app uses

| Service | What it gets | Why | How long Google keeps it |
| --- | --- | --- | --- |
| **Firebase Crashlytics** | Crash and slowdown reports, described below | Finding and fixing bugs | 90 days |
| **Firebase Analytics** | Usage statistics, described below | Knowing which versions and phones are in use | 2 months |
| **Google Play in-app updates** | One Dialer asks the Play Store app on your phone whether an update is available | Settings › Software update | Google Play's own policy |
| **Google Play Billing** (only if you leave a tip) | The tip you choose. Google handles the payment; One Dialer never sees your card or account details | Settings › Support One Dialer. Tips unlock nothing | Google Play's own policy |

Google's own [privacy policy](https://policies.google.com/privacy) applies to these services, and Google may store this data on servers outside your country. Everything is sent over an encrypted connection.

**Crash reports.** If the app crashes, it sends a crash report to Firebase Crashlytics so the bug can be fixed. A crash report contains technical details only: the app version, your phone model and Android version, and where in the app's code the crash happened. It does **not** include phone numbers, contact names, call history or messages.

**Usage statistics.** The app sends usage statistics to Firebase Analytics: when the app is installed (and whether that was through Google Play), opened and updated, how long it is used, and which of its screens (main app or call screen) is open. This data includes the app version, phone model, Android version, language, the country (worked out from the IP address) and a Firebase app instance ID, a random ID made for this installation. It does **not** include phone numbers, contact names, call history or messages, and it does not use your advertising ID. One Dialer shows no ads, and it removes the advertising ID and ad-attribution permissions that Firebase would otherwise add.

**Slowdown reports.** The app also sends limited performance diagnostics to Firebase Crashlytics when it detects a severe slowdown or suspected freeze. You can send recent diagnostics yourself using Settings › Help & feedback › Report lag. These reports include screen and action names, performance timings, visual-effects settings, how many taps reached the app (counts only, never where you tapped), the device's chip, device and app versions, and a technical stack trace when available. Random report and session IDs help match a report to your feedback. They do not contain dialled digits, phone numbers, contact names or IDs, call history, or messages.

Pending diagnostics are stored privately on the phone, excluded from backups, for up to 24 hours (removed on the next maintenance pass while the app is running), with a limit of 20 reports and 256 KB. Firebase may retain a report locally after accepting it and upload it later when a connection is available. A queued confirmation does not mean the server has received the report. Automatic reporting is rate-limited to avoid excessive collection.

**Release notes.** When Google Play has an update for One Dialer, Software update downloads that update's release notes from this website (syedarhamraza.github.io). Nothing about you or your phone is sent with the request.

## Your choices

- **Permissions:** turn off any of One Dialer's permissions at any time in Settings › Apps › One Dialer › Permissions. Features that need a permission ask for it again when you use them.
- **Data on your phone:** clearing One Dialer's storage, or uninstalling it, deletes everything the app keeps on your phone, the private vault included. A backup file you saved stays where you put it.
- **Reports kept by Google:** they carry no name, phone number or account, only the random IDs described above, so they don't identify you. Google deletes them by itself after the times in the table.
- **Questions:** write to arhamraza399@gmail.com.

## Security

There is no account, so there's no password or profile to leak. The private vault is encrypted with a key held in Android's Keystore. Reports and release notes travel over encrypted connections, and nothing about your calls or contacts is sent at all.

## Check it yourself

You don't have to take this policy's word for it. One Dialer is open source: all of its code is public [on GitHub](https://github.com/syedarhamraza/one-dialer), and the version on Google Play is built from that code on GitHub's own servers, with a public log.

[Is One Dialer safe?](https://syedarhamraza.github.io/one-dialer/safety/) lists what the app can and can't do on your phone, and shows how to check every statement in this policy without trusting the developer: in your phone's permission settings, in the Data safety section on Google Play, or by watching the app's connections with a network monitor.

## Children

One Dialer is not directed at children under 13.

## Changes

If this policy changes, the new version will be posted here with a new date. Every change to it is also public in the [project's history on GitHub](https://github.com/syedarhamraza/one-dialer/commits/main/docs/privacy-policy.md).

## Contact

Questions: arhamraza399@gmail.com
