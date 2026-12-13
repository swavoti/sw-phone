/// Release notes shown on Settings › Software update › Changelog, newest first.
///
/// `tool/release.ps1` adds an entry for each new version name in pubspec.yaml; fill in
/// its changes before uploading. Notes can also be written ahead as an
/// [Changelog.inDevelopment] entry for the next version. A test checks that the newest
/// released entry matches pubspec.
/// Several uploads of the same name (`-Rebuild`) share one entry.
class ChangelogEntry {
  /// The version name from pubspec.yaml, e.g. `1.0.0-beta.1` (see [AppVersion]).
  final String version;

  /// Release date as shown to users (e.g. "Oct 2026"), or a status like "In development".
  final String date;
  final List<String> changes;

  const ChangelogEntry({required this.version, required this.date, required this.changes});
}

class Changelog {
  const Changelog._();

  /// Date of notes written ahead of their release. `tool/release.ps1` stamps the month
  /// when it releases that version (as `date: Changelog.inDevelopment` or the quoted string).
  static const String inDevelopment = 'In development';

  static const List<ChangelogEntry> entries = [
    ChangelogEntry(
      version: '1.2.1',
      date: 'Dec 2026',
      changes: [
        'Keypad fills in a phone number you copied',
        'Video calls: tap your camera tile to swap it with the other person\'s video',
        'Ringing calls show up as soon as you unlock the phone',
        'Answering a call on the banner no longer hides it on OPPO, OnePlus and realme',
        'Call screen opens faster when a call comes in',
        'Incoming call notification shows up faster',
        'Incoming calls always show on screen, even with pop-ups turned off',
        'Recents no longer shows a caller twice when the number is saved with and without the country code',
        'Find out why One Dialer is missing from Live Alerts on realme',
        'Helps find why the call screen is slow to appear on some phones',
        'Screen turns off at your ear even when you answer from the banner or island, and stays off in your pocket',
        'Fonts you apply from Themes on realme, OPPO and OnePlus show in the app again',
        'No black screen when One Dialer opens: the app icon shows until your calls appear',
        'App shows English instead of German when your phone\'s language isn\'t supported',
        'No black screen while One Dialer starts on vivo phones',
      ],
    ),
    ChangelogEntry(
      version: '1.2.0',
      date: 'Dec 2026',
      changes: [
        'Help & feedback: join the One Dialer Discord',
        'Choose a cleaner call screen: hide button labels and call details, and turn off the proximity sensor',
        'App lock and a private vault for contacts',
        'Opens straight into Recents, with contact names and photos right away',
        'Fix the app closing right after it opens',
        'Open the app faster when it was already running in the background',
        'Call screen opens straight on your photo background',
        'Better German, and the app\'s full name in a few setup messages',
        'Support page says what stays on your phone instead of "no tracking"',
        'WhatsApp chats open on the first tap',
        'Recents opens with your calls right away again',
        'Answering a call from the pop-up on vivo keeps it in the notification',
        'Block & filter: no more Block messages row, and a cleaner + button',
        'The app icon looks like the Play Store icon again',
      ],
    ),
    ChangelogEntry(
      version: '1.1.1',
      date: 'Nov 2026',
      changes: [
        'Carrier video calls on your SIM',
        'Video call through WhatsApp, Telegram, Meet and other apps',
        'See video, Wi-Fi calling, VoLTE/VoNR and HD on your calls',
        'Recents shows the caller\'s name from your carrier for unsaved numbers',
        'Merge duplicate contacts, Block & filter and Call logs, redesigned like ColorOS',
        'About shows One Dialer\'s copyright and licence',
        'Russian, Spanish, Turkish and German',
        'Support One Dialer: leave a tip through Google Play',
        'A short welcome that helps you set up One Dialer',
        'Send feedback asks whether it\'s a problem, an idea or a question',
        'Brighter End button, new Mute icon, matching call menus, and an option for a blank launch screen',
        'Choose whether Calls groups a contact\'s calls into one row',
        'Choose which SIM to call with for the keypad, tapping a call and swiping',
        'Settings in sections with search, one SIM rule, Keypad settings and VIP calls',
        'Quick calling: tap, call button and swipe to call from your calls',
        'Call backgrounds in your caller\'s photo colours, Blur & dim, and Back up & restore with auto backup',
        'Call screen: caller name and photo look like ColorOS 17, with an option to put the photo above the name',
        'Speaker button on the ongoing-call notification',
        'Call screen: the keypad opens and closes like ColorOS 17, and the call buttons look raised',
        'Keypad search finds numbers from your recent calls',
        'Hold 1 on the keypad to call voicemail',
        'Fix crashes in contacts, call notifications and call announcements',
        'WhatsApp on a contact page opens the main WhatsApp when it\'s cloned',
        'The app uses your phone\'s font on OPPO and realme phones',
        'WhatsApp on a contact page opens WhatsApp directly',
        'Incoming calls pop up on vivo again, and show like Android\'s own on other phones',
        'Fix crashes when calling on some OnePlus phones, in menus and in pickers, and a freeze when a call starts',
        'Performance Monitoring is gone ahead of 1.0.0',
        'vivo: a minimised incoming call stays on the lock screen',
        'vivo shows one island for an incoming call, not two',
        'Saving a new contact to Device works again',
        'Copies from Google Play no longer warn that they\'re unofficial or not from Google Play',
      ],
    ),
    ChangelogEntry(
      version: '1.1.0',
      date: 'Nov 2026',
      changes: [
        'Carrier video calls on your SIM',
        'Video call through WhatsApp, Telegram, Meet and other apps',
        'See video, Wi-Fi calling, VoLTE/VoNR and HD on your calls',
        'Recents shows the caller\'s name from your carrier for unsaved numbers',
        'Merge duplicate contacts, Block & filter and Call logs, redesigned like ColorOS',
        'About shows One Dialer\'s copyright and licence',
        'Russian, Spanish, Turkish and German',
        'A short welcome that helps you set up One Dialer',
        'Send feedback asks whether it\'s a problem, an idea or a question',
        'Brighter End button, new Mute icon, matching call menus, and an option for a blank launch screen',
        'Choose whether Calls groups a contact\'s calls into one row',
        'Choose which SIM to call with for the keypad, tapping a call and swiping',
        'Settings in sections with search, one SIM rule, Keypad settings and VIP calls',
        'Quick calling: tap, call button and swipe to call from your calls',
        'Call backgrounds in your caller\'s photo colours, Blur & dim, and Back up & restore with auto backup',
        'Call screen: caller name and photo look like ColorOS 17, with an option to put the photo above the name',
        'Speaker button on the ongoing-call notification',
        'Call screen: the keypad opens and closes like ColorOS 17, and the call buttons look raised',
        'Keypad search finds numbers from your recent calls',
        'Hold 1 on the keypad to call voicemail',
        'Fix crashes in contacts, call notifications and call announcements',
        'WhatsApp on a contact page opens the main WhatsApp when it\'s cloned',
        'The app uses your phone\'s font on OPPO and realme phones',
        'WhatsApp on a contact page opens WhatsApp directly',
        'Incoming calls pop up on vivo again, and show like Android\'s own on other phones',
        'Fix crashes when calling on some OnePlus phones, in menus and in pickers, and a freeze when a call starts',
        'Performance Monitoring is gone ahead of 1.0.0',
        'vivo: a minimised incoming call stays on the lock screen',
        'vivo shows one island for an incoming call, not two',
        'Saving a new contact to Device works again',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0',
      date: 'Nov 2026',
      changes: [
        'Call backgrounds in your caller\'s photo colours, Blur & dim, and Back up & restore with auto backup',
        'Call screen: caller name and photo look like ColorOS 17, with an option to put the photo above the name',
        'Speaker button on the ongoing-call notification on ColorOS, turn on Live alerts for One dialer',
        'Call screen: the keypad opens and closes like ColorOS 17, and the call buttons look raised',
        'vivo: a minimised incoming call stays on the lock screen',
        'vivo shows one island for an incoming call, not two',
        'Saving a new contact to Device works again',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0-beta.8',
      date: 'Nov 2026',
      changes: [
        'Flash notification for incoming calls',
        'New call screen buttons with cleaner icons, a blur while calling and smoother animations',
        'Option to hide numbers on the call screen',
        'One app icon that looks right in themed, colored and dark home screen styles',
        'Live Update capsule is now an experimental option, off by default',
        'SMS reply opens your messages app with the text ready to send',
        'New Calls and Contacts icons in the nav bar',
        'Bug fixes and performance improvements',
        'The app follows the font you picked on your phone',
        'End a held call without switching to it',
        'Speed dial menu, copy numbers and delete single calls',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0-beta.7',
      date: 'Nov 2026',
      changes: [
        'New glossy Phone and Contacts icons. Prefer the old ones? Settings › App icon › Classic',
        'After updating, add the Phone icon to your home screen again from the app drawer',
        'Liquid glass: turn it on in Settings › Display & effects › Glass & blur, for the nav bar alone or for buttons and menus too',
        'A new ColorOS-style green Call button with our own handset, on the keypad, the call screen and every green button',
        'Dual SIM: each Call button shows its SIM number in the corner of the handset',
        'Settings is grouped by topic, with pictures that preview display and dialing choices',
        'Conference calls: Merge appears whenever two calls can be joined, and the merged call shows as one call',
        'Call screen edge glow: Classic, Soft or Bold, in Settings › Answer buttons',
        'Return to call shows a handset with sound waves, and always sits beside the nav bar',
        'Contact pages get cleaner rows with thin icons, the ringtone\'s name and a two-line call log',
        'Keypad: tap and hold the number to copy or paste, and numbers typed with 00 find your saved contacts',
        'Light mode: clearer see-through glass and new ColorOS 17 alerts',
        'Add call during a call opens the keypad',
        'The call screen shows the caller\'s photo right away and opens faster',
        'Fixed four crashes reported from earlier betas',
        'A copy that wasn\'t installed from Google Play now says so once, since it won\'t get updates',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0-beta.6',
      date: 'Nov 2026',
      changes: [
        'New ColorOS 17 incoming call ball: drag it to answer or decline, and it springs into End',
        'Settings › Incoming call reminders, Answer/End calls and Answer buttons pages, with Answer call direction and Announce incoming calls',
        'Active call buttons get the Answer ball\'s glass finish',
        'Return to call opens the call screen and sits beside the nav bar',
        'Phones with 4 GB of RAM start with reduced visual and call screen effects',
        'Fixed the Calls list freezing with a long call history when Hide blocked calls is on',
        'Fixed a crash when a call ends just as you tap a call button',
        'Fixed rare crashes when opening the app, from a phone link, or in a cloned copy of the app',
        'The app sends anonymous usage statistics (Firebase Analytics, no advertising ID) to help improve it',
        'Performance reports now show how smooth each tap and tab switch was, and can tell when the screen stops responding to touches',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0-beta.5',
      date: 'Oct 2026',
      changes: [
        'Light mode gets the ColorOS 17 glass look, with soft shadows under buttons and bars',
        'Calls from other calling apps show in Calls on Android 16.1 and later',
        'The back swipe previews the page behind on every screen',
        'Settings › Reduce visual effects: full, reduced or off (no blur), for phones that lag or freeze',
        'Settings › Call screen effects: the same choice for the call screen',
        'Severe slowdowns can now send limited performance diagnostics to help improve responsiveness',
        'Settings › Help & feedback › Report lag lets you send recent diagnostics and copy a report ID',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0-beta.4',
      date: 'Oct 2026',
      changes: [
        'Block & filter and the contact picker can now be searched',
        'Adding a contact whose number or name is already saved (also from a QR code) asks first',
        'Merging duplicate contacts asks first',
        'Swipe to call or message on Calls and Contacts rows is removed: tap the row or its info button',
        'Call history asks before deleting and updates immediately; private blocked-call entries can also be deleted',
        'Hide blocked calls now also hides older calls from numbers on your block list',
        'Dual SIM: Settings › Tap a recent call can be set to Choose SIM and call',
        'Contacts ⋮ › Manage contacts: profile pictures, contacts without numbers, accounts to display, sort and name format, default save location, import and export .vcf, SIM card contacts and merging duplicates',
        'Updated the keypad Add to Contacts menu and removed keypad menu icons',
        'Contact QR codes include all phone numbers in a camera-friendly format',
        'Adding a contact from a scanned QR code or another app now keeps all its numbers',
        'New green frosted-glass icons for Phone and Contacts, with matching notification icons',
        'A polished call screen: its own colourful backdrop, bigger menus, glassy buttons and a smoother Answer animation',
        'Call notes can be deleted and show under the number in Calls',
        'The call audio menu names each Bluetooth device',
        'Incoming calls appear faster; answering opens the call screen, with one "Call ended"',
        'Missed-call notifications show the time, stay dismissed, and clear when you open the app',
        'Typed digits sit above the keypad, and long numbers shrink to fit',
        'Settings › Help & feedback',
        'Back uses Android\'s predictive back gesture',
        'Pages bounce gently at their ends, and the contact QR code has a new look',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0-beta.3',
      date: 'Oct 2026',
      changes: [
        'Much smoother menus, contact pages and keypad, especially on Samsung Galaxy and other Snapdragon phones',
        'Tapping a recent call now opens its details instead of calling. Prefer the old way? Settings › Tap a recent call › Write in keypad',
        'Dual SIM: two Call buttons on the keypad, or choose the SIM each time (Settings › Choose SIM for calls)',
        'A new contact page: Call, Message and Video (Google Meet) buttons, WhatsApp, SIM card for calls and where the contact is saved',
        'A new contact editor: choose where to save (phone, SIM or Google account)',
        'New contact now slides up from the bottom, like the keypad',
        'Alerts and menus now match the frosted glass look of the rest of the app',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0-beta.2',
      date: 'Oct 2026',
      changes: [
        'Contacts redesigned: favourites under a star, My contact card and My groups, an A–Z index, and tap to open a contact',
        'A new contact page: big photo, Call and Message buttons, all numbers, ringtone and your recent calls with this contact',
        'A new contact editor: Cancel and Done at the top, pick where to save, and Show more for extra fields',
        'The keypad is now frosted glass, with glass keys that match the rest of the app',
        'The app now looks the same on every phone, scaling to your screen size',
        'Smoother switching between Calls and Contacts',
        'Fixed menus opening in the wrong place on smaller phones',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0-beta.1',
      date: 'Oct 2026',
      changes: [
        'One Dialer is now in open beta. Thank you for testing!',
        'A new look: frosted glass buttons, nav bar and menus, styled like the call screen',
        'Calls: All and Missed tabs, a big title and flat rows; tap a call to call back, ⓘ for details',
        'Buttons morph smoothly: All | Missed becomes Add to contact while you type, and Select all while selecting',
        'Menus pop open beside their button; slide your finger across and lift to pick',
        'Scrolling Calls tucks the keypad away, and it springs back up from the dialpad button',
        'Typed-number matches now look like your call list',
      ],
    ),
    ChangelogEntry(
      version: '1.0.0-alpha.1',
      date: 'Oct 2026',
      changes: [
        'One Dialer is now in closed testing on Google Play. Thank you for trying it!',
        'Keypad with contact search, speed dial and dual-SIM calling',
        'Calls and Contacts tabs, with swipe to call or message',
        'Full-screen incoming calls, and a call screen over your wallpaper',
        'Block numbers, hidden callers or everyone not in your contacts',
        'Quick decline messages',
        'Check for updates in Settings › Software update',
      ],
    ),
  ];
}

/// Build details passed in at build time (see tool/release.ps1). Empty in plain
/// `flutter run` builds.
class BuildInfo {
  const BuildInfo._();

  /// Short git commit the build was made from.
  static const String commit = String.fromEnvironment('GIT_SHA');
}
