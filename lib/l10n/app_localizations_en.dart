// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get languageName => 'English';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get dismissMenu => 'Dismiss menu';

  @override
  String get share => 'Share';

  @override
  String get more => 'More';

  @override
  String get back => 'Back';

  @override
  String get soon => 'Soon';

  @override
  String get all => 'All';

  @override
  String get selectAll => 'Select all';

  @override
  String get deselectAll => 'Deselect all';

  @override
  String get selectItems => 'Select items';

  @override
  String get search => 'Search';

  @override
  String get searchContacts => 'Search contacts';

  @override
  String get clear => 'Clear';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get searchByVoice => 'Search by voice';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String dateWheelDay(String day) {
    return 'Day $day';
  }

  @override
  String dateWheelYear(String year) {
    return 'Year $year';
  }

  @override
  String get navCalls => 'Calls';

  @override
  String get navContacts => 'Contacts';

  @override
  String get returnToCall => 'Return to call';

  @override
  String get createContact => 'Create contact';

  @override
  String get showKeypad => 'Show keypad';

  @override
  String get settingsLanguageHeader => 'Language';

  @override
  String get settingsAppLanguage => 'App language';

  @override
  String get settingsAppLanguageSubtitle => 'Only changes this app';

  @override
  String get settingsLanguageSystem => 'Same as phone';

  @override
  String get settingsAndroidLanguage => 'Android language settings';

  @override
  String get settingsAndroidLanguageSubtitle =>
      'Choose the language in Android\'s settings';

  @override
  String get keypadLatinLetters => 'Show ABC on keypad';

  @override
  String get call => 'Call';

  @override
  String get message => 'Message';

  @override
  String get add => 'Add';

  @override
  String get block => 'Block';

  @override
  String get unblock => 'Unblock';

  @override
  String get settings => 'Settings';

  @override
  String get notes => 'Notes';

  @override
  String get moreOptions => 'More options';

  @override
  String get voicemail => 'Voicemail';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours hr $minutes min';
  }

  @override
  String durationMinutesSeconds(String minutes, String seconds) {
    return '$minutes min $seconds sec';
  }

  @override
  String durationSeconds(String seconds) {
    return '$seconds sec';
  }

  @override
  String get privateNumber => 'Private number';

  @override
  String appVideo(String app) {
    return '$app video';
  }

  @override
  String videoCallOnApp(String app) {
    return 'Video call on $app';
  }

  @override
  String callOnApp(String app) {
    return 'Call on $app';
  }

  @override
  String get callTypeOutgoing => 'Outgoing call';

  @override
  String get callTypeMissed => 'Missed call';

  @override
  String get callTypeRejected => 'Rejected call';

  @override
  String get callTypeBlocked => 'Blocked call';

  @override
  String get callTypeVoicemail => 'Voicemail';

  @override
  String get callNotConnected => '(Not connected)';

  @override
  String get callTypeIncoming => 'Incoming call';

  @override
  String get speedDialNoNumber => 'No speed dial number';

  @override
  String speedDialAssignPrompt(String digit) {
    return 'Assign a contact to key $digit?';
  }

  @override
  String get assign => 'Assign';

  @override
  String get couldNotPlaceCall => 'Couldn\'t place the call';

  @override
  String get keypadNumberEmpty => 'Number, empty. Long-press to paste';

  @override
  String keypadNumber(String number) {
    return 'Number $number';
  }

  @override
  String get keypadZeroHint => '0, long-press for plus';

  @override
  String get keypadVoicemailHint => '1, long-press for voicemail';

  @override
  String keypadDigitHint(String digit) {
    return '$digit, long-press for speed dial';
  }

  @override
  String get hideKeypad => 'Hide keypad';

  @override
  String callWithSim(String slot, String sim) {
    return 'Call with SIM $slot, $sim';
  }

  @override
  String get keypadDeleteHint => 'Delete, long-press to clear';

  @override
  String get addPause => 'Add 2-sec pause';

  @override
  String get addWait => 'Add wait';

  @override
  String get sendMessage => 'Send message';

  @override
  String get speedDialNumbers => 'Speed dial numbers';

  @override
  String speedDialKey(String digit) {
    return 'Speed dial $digit';
  }

  @override
  String get speedDial => 'Speed dial';

  @override
  String get speedDialAssignContacts => 'Assign contacts';

  @override
  String speedDialRemoved(String name, String digit) {
    return 'Removed $name from $digit';
  }

  @override
  String get callLogs => 'Call logs';

  @override
  String get deleteCallHistory => 'Delete call history';

  @override
  String deleteCallsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count calls?',
      one: 'Delete call?',
    );
    return '$_temp0';
  }

  @override
  String get deleteCallsMessage =>
      'The selected call history will be removed from this phone.';

  @override
  String get couldNotDeleteCalls => 'Couldn\'t delete call history. Try again.';

  @override
  String get couldNotDeleteContacts => 'Couldn\'t delete contacts. Try again.';

  @override
  String get showAllCalls => 'Show all calls';

  @override
  String get showAppCallsOnly => 'Show app calls only';

  @override
  String get showBlockedCalls => 'Show blocked calls';

  @override
  String get hideBlockedCalls => 'Hide blocked calls';

  @override
  String blockNumberTitle(String number) {
    return 'Block $number?';
  }

  @override
  String blockNumbersTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Block $count numbers?',
      one: 'Block 1 number?',
    );
    return '$_temp0';
  }

  @override
  String get blockNumbersMessage =>
      'You won\'t get calls from blocked numbers.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
    );
    return '$_temp0';
  }

  @override
  String get recentsSetDefaultMessage =>
      'Set One Dialer as your default phone app to see recent calls';

  @override
  String get setAsDefault => 'Set as default';

  @override
  String get recentsNoAppCalls => 'No app calls';

  @override
  String get recentsNoRecentCalls => 'No recent calls';

  @override
  String get recentsNoMissedCalls => 'No missed calls';

  @override
  String get recentsFilterMissed => 'Missed';

  @override
  String get addToContacts => 'Add to Contacts';

  @override
  String get callDetails => 'Call details';

  @override
  String contactLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'mobile': 'Mobile',
      'home': 'Home',
      'work': 'Work',
      'workMobile': 'Work mobile',
      'main': 'Main',
      'phone': 'Phone',
      'faxHome': 'Home fax',
      'faxWork': 'Work fax',
      'faxOther': 'Other fax',
      'pager': 'Pager',
      'workPager': 'Work pager',
      'school': 'School',
      'car': 'Car',
      'companyMain': 'Company main',
      'callback': 'Callback',
      'assistant': 'Assistant',
      'birthday': 'Birthday',
      'anniversary': 'Anniversary',
      'homepage': 'Homepage',
      'blog': 'Blog',
      'profile': 'Profile',
      'brother': 'Brother',
      'sister': 'Sister',
      'child': 'Child',
      'father': 'Father',
      'mother': 'Mother',
      'parent': 'Parent',
      'friend': 'Friend',
      'manager': 'Manager',
      'partner': 'Partner',
      'relative': 'Relative',
      'spouse': 'Spouse',
      'domesticPartner': 'Domestic partner',
      'referredBy': 'Referred by',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String addressLabel(String label) {
    return '$label address';
  }

  @override
  String get accountSamsung => 'Samsung account';

  @override
  String get accountSimServiceNumbers => 'SIM service numbers';

  @override
  String get accountSimCard => 'SIM card';

  @override
  String get accountThisDevice => 'This device';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
    );
    return '$_temp0';
  }

  @override
  String get justOnce => 'Just once';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get edit => 'Edit';

  @override
  String get video => 'Video';

  @override
  String get videoCallMark => 'Video call';

  @override
  String get wifiCallMark => 'Wi-Fi call';

  @override
  String get volteCall => 'VoLTE call';

  @override
  String get vonrCall => '5G voice call';

  @override
  String get remove => 'Remove';

  @override
  String get custom => 'Custom';

  @override
  String get allow => 'Allow';

  @override
  String get select => 'Select';

  @override
  String get merge => 'Merge';

  @override
  String get import => 'Import';

  @override
  String get qrScanHint => 'Scan with a phone camera to add this contact';

  @override
  String deleteContactTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get deleteContactMessage =>
      'This contact will be removed from this phone and from its accounts.';

  @override
  String get shareVcf => 'vCard file (VCF)';

  @override
  String get shareText => 'Text';

  @override
  String get qrCode => 'QR code';

  @override
  String get blockContact => 'Block contact';

  @override
  String get unblockContact => 'Unblock contact';

  @override
  String get askEveryTime => 'Ask every time';

  @override
  String get contactNotFound => 'Contact not found';

  @override
  String get addToFavourites => 'Add to favourites';

  @override
  String get removeFromFavourites => 'Remove from favourites';

  @override
  String get defaultNumber => 'Default';

  @override
  String get ringtone => 'Ringtone';

  @override
  String get organization => 'Work';

  @override
  String get website => 'Website';

  @override
  String get simForCalls => 'SIM card for calls';

  @override
  String get storageLocations => 'Storage locations';

  @override
  String get viewAll => 'View all';

  @override
  String get selectContact => 'Select contact';

  @override
  String get noMatchingContacts => 'No matching contacts';

  @override
  String get noCallsWithContact => 'No calls with this contact yet';

  @override
  String get unlink => 'Unlink';

  @override
  String get unlinkAll => 'Unlink all';

  @override
  String deleteContactsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count contacts?',
      one: 'Delete contact?',
    );
    return '$_temp0';
  }

  @override
  String get deleteContactsMessage =>
      'They will be removed from this phone and from their accounts.';

  @override
  String get manageContacts => 'Manage contacts';

  @override
  String get reorderFavourites => 'Reorder favourites';

  @override
  String get contactsAccessMessage =>
      'Allow access to your contacts to see them here and show names for calls';

  @override
  String get alphabetIndex => 'Alphabet index';

  @override
  String get createNewContact => 'Create new contact';

  @override
  String get updateExistingContact => 'Update existing contact';

  @override
  String get customLabel => 'Custom label';

  @override
  String get noContactsToExport => 'No contacts to export';

  @override
  String get couldNotOpenFile => 'Couldn\'t open the file';

  @override
  String get noContactsInFile => 'No contacts in this file';

  @override
  String importContactsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count contacts?',
      one: 'Import 1 contact?',
    );
    return '$_temp0';
  }

  @override
  String importContactsMessage(String account) {
    return 'They will be saved to $account.';
  }

  @override
  String contactsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts imported',
      one: 'Contact imported',
    );
    return '$_temp0';
  }

  @override
  String get couldNotImportContacts => 'Couldn\'t import these contacts';

  @override
  String get showContactPhotos => 'Show contact\'s profile picture';

  @override
  String get onlyContactsWithNumbers => 'Only display contacts with numbers';

  @override
  String get contactsToDisplay => 'Contacts to display';

  @override
  String get sortBy => 'Sort by';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get nameFormat => 'Name format';

  @override
  String get firstNameFirst => 'First name first';

  @override
  String get lastNameFirst => 'Last name first';

  @override
  String get defaultSaveLocation => 'Default save location';

  @override
  String get phoneDefault => 'Phone default';

  @override
  String get importContacts => 'Import contacts';

  @override
  String get fromVcf => 'From a .vcf file';

  @override
  String get exportContacts => 'Export contacts';

  @override
  String get asVcf => 'As a .vcf file';

  @override
  String get simContacts => 'SIM card contacts';

  @override
  String get mergeDuplicates => 'Merge duplicate contacts';

  @override
  String get simReadError => 'Couldn\'t read the SIM card';

  @override
  String get simReading => 'Reading the SIM card…';

  @override
  String get simEmpty => 'No contacts on the SIM card';

  @override
  String get allSavedInContacts => 'All saved in Contacts';

  @override
  String importToContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count to Contacts',
    );
    return '$_temp0';
  }

  @override
  String mergeGroupTitle(String count) {
    return 'Merge $count contacts?';
  }

  @override
  String mergeGroupMessage(String name) {
    return 'They become one contact named $name, with all their numbers and details.';
  }

  @override
  String contactsMerged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts merged',
      one: 'Contacts merged',
    );
    return '$_temp0';
  }

  @override
  String get couldNotMergeContacts => 'Couldn\'t merge these contacts';

  @override
  String get noDuplicateContacts => 'No duplicate contacts';

  @override
  String get recentSearches => 'Recent searches';

  @override
  String get clearAll => 'Clear all';

  @override
  String get noResultsFound => 'No results found';

  @override
  String foundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count found',
    );
    return '$_temp0';
  }

  @override
  String removeItem(String item) {
    return 'Remove $item';
  }

  @override
  String get done => 'Done';

  @override
  String get discard => 'Discard';

  @override
  String get change => 'Change';

  @override
  String get contactReadOnly =>
      'This contact\'s account is read-only, so it can\'t be changed here';

  @override
  String get couldNotSaveContact => 'Couldn\'t save the contact';

  @override
  String alreadySavedAs(String number, String name) {
    return '$number is already saved as $name.';
  }

  @override
  String alreadyInContacts(String name) {
    return '$name is already in your contacts.';
  }

  @override
  String get alreadyInContactsTitle => 'Already in contacts';

  @override
  String saveAnotherAnyway(String duplicate) {
    return '$duplicate Save another contact anyway?';
  }

  @override
  String get saveAnyway => 'Save anyway';

  @override
  String get saveOrDiscard => 'Save your edits?';

  @override
  String get couldNotLoadContactRetry => 'Couldn\'t load the contact. Retry';

  @override
  String get email => 'Email';

  @override
  String get addEmail => 'Add email';

  @override
  String get addWebsite => 'Add website';

  @override
  String get relationships => 'Relationships';

  @override
  String get addRelationship => 'Add relationship';

  @override
  String get showLess => 'Show less';

  @override
  String get showMore => 'Show more';

  @override
  String get newContact => 'New contact';

  @override
  String get addToExistingContact => 'Add to existing contact';

  @override
  String get editContact => 'Edit contact';

  @override
  String get couldNotLoadAccounts => 'Couldn\'t load accounts';

  @override
  String get loadingAccounts => 'Loading accounts…';

  @override
  String saveToAccount(String account) {
    return 'Save to $account';
  }

  @override
  String get profilePicture => 'Profile picture';

  @override
  String get camera => 'Camera';

  @override
  String get selectPhotos => 'Select photos';

  @override
  String get deleteProfilePicture => 'Delete profile picture';

  @override
  String get couldNotOpenCamera => 'Couldn\'t open the camera';

  @override
  String get couldNotOpenApp => 'Couldn\'t open the app';

  @override
  String get followSystem => 'Follow system';

  @override
  String get customRingtone => 'Custom ringtone';

  @override
  String get fromFollowingAccount => 'From the following account';

  @override
  String get fewerNameFields => 'Fewer name fields';

  @override
  String get moreNameFields => 'More name fields';

  @override
  String get namePrefix => 'Name prefix';

  @override
  String get middleName => 'Middle name';

  @override
  String get nameSuffix => 'Name suffix';

  @override
  String get name => 'Name';

  @override
  String get number => 'Number';

  @override
  String get workInfo => 'Work info';

  @override
  String get company => 'Company';

  @override
  String get jobTitle => 'Job title';

  @override
  String get department => 'Department';

  @override
  String get address => 'Address';

  @override
  String get street => 'Street';

  @override
  String get city => 'City';

  @override
  String get stateProvince => 'State/Province';

  @override
  String get postalCode => 'Postal code';

  @override
  String get country => 'Country';

  @override
  String get addAddress => 'Add address';

  @override
  String get importantDate => 'Important date';

  @override
  String get importantDates => 'Important dates';

  @override
  String get addImportantDate => 'Add important date';

  @override
  String get noGroupsInAccount => 'No groups in this account';

  @override
  String get groups => 'Groups';

  @override
  String get enterNumber => 'Enter number';

  @override
  String get chooseFromContacts => 'Choose from contacts';

  @override
  String get blockingNeedsScreeningRole =>
      'Set One Dialer as your caller ID & spam app to block these calls';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get blockAndFilter => 'Block & filter';

  @override
  String get blockingPaused => 'Blocking rules are paused';

  @override
  String get blockingPausedSubtitle =>
      'Another app screens your calls. Tap to let One Dialer screen them.';

  @override
  String get blockUnknown => 'Block unknown/private numbers';

  @override
  String get blockUnknownSubtitle => 'Callers who hide their number';

  @override
  String get blockNonContacts => 'Block calls from numbers not in Contacts';

  @override
  String get blockNonContactsSubtitle => 'Only your contacts can ring you';

  @override
  String get blockedNumbers => 'Blocked numbers';

  @override
  String get blockedCalls => 'Blocked calls';

  @override
  String get addCall => 'Add call';

  @override
  String get note => 'Note';

  @override
  String get editNote => 'Edit note';

  @override
  String get videoCall => 'Video call (Meet)';

  @override
  String get switchToVideoCall => 'Switch to video call';

  @override
  String get carrierVideo => 'Carrier video';

  @override
  String get cameraNeeded => 'Allow the camera to make video calls';

  @override
  String get answerAsVoice => 'Answer as voice call';

  @override
  String get videoRequest => 'Switch to a video call?';

  @override
  String get accept => 'Accept';

  @override
  String get switchToVoice => 'Switch to voice call';

  @override
  String get cameraOff => 'Turn camera off';

  @override
  String get cameraOn => 'Turn camera on';

  @override
  String get flipCamera => 'Flip camera';

  @override
  String get swapVideos => 'Swap videos';

  @override
  String get incomingVideo => 'Video call';

  @override
  String get incomingVideoCall => 'Incoming video call';

  @override
  String get videoUnavailable => 'Video calling isn\'t available';

  @override
  String get networkUnreachable => 'Couldn\'t reach the network';

  @override
  String get networkBusy => 'The network is busy';

  @override
  String get noService => 'No service';

  @override
  String get voiceCall => 'Voice call';

  @override
  String get mute => 'Mute';

  @override
  String get hold => 'Hold';

  @override
  String get resume => 'Resume';

  @override
  String get headset => 'Headset';

  @override
  String get speaker => 'Speaker';

  @override
  String get audioPhone => 'Phone';

  @override
  String get wiredHeadset => 'Wired headset';

  @override
  String get endCall => 'End call';

  @override
  String get end => 'End';

  @override
  String get dialPad => 'Dial pad';

  @override
  String get callNote => 'Call note';

  @override
  String get callNoteHint => 'Write something to remember from this call';

  @override
  String get conferenceCall => 'Conference call';

  @override
  String get unknown => 'Unknown';

  @override
  String get lineBusy => 'Line busy';

  @override
  String get callDeclined => 'Call declined';

  @override
  String get callCancelled => 'Call cancelled';

  @override
  String get callFailed => 'Call failed';

  @override
  String get callEnded => 'Call ended';

  @override
  String get connected => 'Connected';

  @override
  String get calling => 'Calling';

  @override
  String get onHold => 'On hold';

  @override
  String get phoneCall => 'Phone call';

  @override
  String get hdCall => 'HD call';

  @override
  String switchToOnHold(String name) {
    return 'Switch to $name, on hold';
  }

  @override
  String get switchCall => 'Switch';

  @override
  String get declineWithSms => 'SMS reply';

  @override
  String get answer => 'Answer';

  @override
  String get decline => 'Decline';

  @override
  String get answerVerb => 'answer';

  @override
  String get declineVerb => 'decline';

  @override
  String swipeUpDownHint(String up, String down) {
    return 'Swipe up to $up, down to $down';
  }

  @override
  String swipeUpHint(String action) {
    return 'Swipe up to $action';
  }

  @override
  String get effectsFull => 'Full effects';

  @override
  String get effectsReduced => 'Reduced effects';

  @override
  String get effectsOff => 'Effects off';

  @override
  String get off => 'Off';

  @override
  String get always => 'Always';

  @override
  String get whenToAnnounce => 'When to announce';

  @override
  String get announceOnBluetooth => 'When connected to Bluetooth';

  @override
  String get announceOnHeadphones => 'When headphones are plugged in';

  @override
  String get incomingCallReminders => 'Incoming calls';

  @override
  String get incomingFootnote =>
      'Only for calls that come in while the phone is unlocked.';

  @override
  String get banner => 'Banner';

  @override
  String get answerInBanner => 'Keep answered calls in the banner';

  @override
  String get answerInBannerSubtitle =>
      'Keep the call small at the top of the screen';

  @override
  String get fullScreen => 'Full screen';

  @override
  String get announceCalls => 'Announce incoming calls';

  @override
  String get announceCallsSubtitle => 'Says the caller\'s name while it rings';

  @override
  String get flashOnCall => 'Flash notification';

  @override
  String get flashOnCallSubtitle => 'Blink the camera flash while a call rings';

  @override
  String get systemFlash => 'Your phone has its own flash notification';

  @override
  String get systemFlashSubtitle =>
      'Turn one off, or both blink. Look in Notifications or Accessibility';

  @override
  String get swipeUpToAnswer => 'Swipe up to answer';

  @override
  String get swipeDownToAnswer => 'Swipe down to answer';

  @override
  String get answerButtons => 'Call screen';

  @override
  String get twoButtons => '2 buttons';

  @override
  String get oneButton => '1 button';

  @override
  String get answerCall => 'Answer call';

  @override
  String get callScreenEffects => 'Call screen effects';

  @override
  String get callScreenEffectsSubtitle => 'Glass and glow on the call screen';

  @override
  String get callScreenAnimations => 'Call screen animations';

  @override
  String get callScreenAnimationsSubtitle =>
      'Motion when the call screen opens, answers and changes';

  @override
  String get hideContactNumbers => 'Hide contact phone numbers';

  @override
  String get hideContactNumbersSubtitle =>
      'Saved contacts show by name only, also in Calls';

  @override
  String get callButtonLabels => 'Show button labels';

  @override
  String get callButtonLabelsSubtitle =>
      'Words under the call screen\'s buttons';

  @override
  String get callScreenDetails => 'Show call details';

  @override
  String get callScreenDetailsSubtitle => 'Status, country, HD and SIM marks';

  @override
  String get proximitySensor => 'Proximity sensor';

  @override
  String get proximitySensorSubtitle =>
      'Turns the screen off when the phone is at your ear';

  @override
  String get callerPhoto => 'Caller photo';

  @override
  String get callerPhotoSubtitle =>
      'Where a contact’s photo sits on the call screen';

  @override
  String get callerPhotoSide => 'Beside the name';

  @override
  String get callerPhotoStacked => 'Above the name';

  @override
  String secondsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds',
      one: '1 second',
    );
    return '$_temp0';
  }

  @override
  String get answerEndCalls => 'Answering and ending calls';

  @override
  String get vibrateAnswerEnd => 'Vibrate when a call is answered or ends';

  @override
  String get autoAnswer => 'Auto-answer on headphones';

  @override
  String get autoAnswerSubtitle => 'Bluetooth or wired';

  @override
  String get autoAnswerDelay => 'Delay auto answer';

  @override
  String get replyWithSms => 'Reply with SMS';

  @override
  String get speakerDefault => 'Calls default to speaker';

  @override
  String get speakerDefaultSubtitle =>
      'Not when headphones or Bluetooth are connected';

  @override
  String get quickDeclineMessage => 'Quick decline message';

  @override
  String get quickDeclineMessages => 'Quick decline messages';

  @override
  String get quickDeclineHint => 'Sent when you decline a call with a message';

  @override
  String get addMessage => 'Add message';

  @override
  String get settingNotAvailable => 'This phone doesn\'t have that setting';

  @override
  String get notDefaultApp => 'Not your default phone app';

  @override
  String get notDefaultAppSubtitle => 'Incoming calls use another app';

  @override
  String get notificationsOff => 'Notifications are off';

  @override
  String get notificationsOffSubtitle =>
      'You won\'t see incoming or missed calls';

  @override
  String get fullScreenOff => 'Full-screen calls are off';

  @override
  String get fullScreenOffSubtitle =>
      'Incoming calls only show as a notification';

  @override
  String get ringPopupOff => 'Call pop-ups are off';

  @override
  String get ringPopupOffSubtitle => 'Incoming calls can\'t pop up on screen';

  @override
  String get xiaomiPopupsOff => 'Call screen blocked';

  @override
  String get xiaomiPopupsOffSubtitle =>
      'Allow lock screen and pop-up windows in Other permissions';

  @override
  String get blockingPausedShort => 'Another app screens your calls';

  @override
  String get bluetoothNamesHidden => 'Bluetooth names hidden';

  @override
  String get bluetoothNamesHiddenSubtitle =>
      'Calls can\'t tell your watch from your earbuds';

  @override
  String get fix => 'Fix';

  @override
  String get callSettings => 'Call settings';

  @override
  String get needsAttention => 'Needs attention';

  @override
  String get callerIdentification => 'Caller identification';

  @override
  String get callerIdSpamApp => 'Caller ID & spam app';

  @override
  String get carrierSettings => 'Carrier-related settings';

  @override
  String get softwareUpdate => 'Software update';

  @override
  String get supportOneDialer => 'Support One Dialer';

  @override
  String get leaveATip => 'Leave a tip';

  @override
  String get tipSmall => 'Small tip';

  @override
  String get tipMedium => 'Medium tip';

  @override
  String get tipLarge => 'Large tip';

  @override
  String get tipsLoading => 'Loading…';

  @override
  String get tipsUnavailable =>
      'Tips aren\'t available right now. Google Play is needed to leave one.';

  @override
  String get tipThanks => 'Thank you for supporting One Dialer!';

  @override
  String get tipPending =>
      'Your tip is pending. It goes through once the payment clears.';

  @override
  String get tipFailed => 'The tip didn\'t go through. You weren\'t charged.';

  @override
  String get supportIntro =>
      'One Dialer is free, with no ads, and it stays that way. Your calls, contacts and call history never leave your phone. If it\'s useful to you and you\'d like to help keep it going, you can leave a one-time tip. Tips don\'t unlock anything.';

  @override
  String get supportThanksTitle => 'Thank you for your support';

  @override
  String get rateOnPlay => 'Rate on Google Play';

  @override
  String get shareApp => 'Share One Dialer';

  @override
  String shareAppText(String url) {
    return 'Try One Dialer, a free phone app with no ads: $url';
  }

  @override
  String get helpFeedback => 'Help & feedback';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get aboutOneDialer => 'About One Dialer';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get openDetails => 'Open details';

  @override
  String get writeInKeypad => 'Write in keypad';

  @override
  String get tapRecentCall => 'Tap a recent call';

  @override
  String get chooseSimForCalls => 'Which SIM to call with';

  @override
  String get appearance => 'Appearance';

  @override
  String get lagSuggestMessage =>
      'One Dialer is lagging on this phone. Fewer effects keep it smooth. You can change this in Settings › Display & effects.';

  @override
  String get reduce => 'Reduce';

  @override
  String get reduceVisualEffects => 'Reduce visual effects';

  @override
  String get displaySize => 'Display size';

  @override
  String get displaySizeSmall => 'Small';

  @override
  String get displaySizeDefault => 'Default';

  @override
  String get displaySizeLarge => 'Large';

  @override
  String get displaySizeLarger => 'Larger';

  @override
  String get displaySizeApp => 'App size';

  @override
  String get displaySizeNavBar => 'Navigation bar size';

  @override
  String get reduceVisualEffectsSubtitle =>
      'Less blur runs smoother on slower phones';

  @override
  String get callScreenEdgeGlow => 'Call screen edge glow';

  @override
  String get darkModeEdgeGlow => 'Glow strength';

  @override
  String get edgeGlowClassic => 'Classic';

  @override
  String get edgeGlowSoft => 'Soft';

  @override
  String get edgeGlowBold => 'Bold';

  @override
  String get glassStyle => 'Glass style';

  @override
  String get navBarFrosted => 'Edge glow';

  @override
  String get navBarLiquid => 'Liquid glass';

  @override
  String get navBarGlass => 'Glass effect';

  @override
  String get navGlassPremium => 'Full refraction';

  @override
  String get navGlassStandard => 'Light';

  @override
  String get navGlassAuto => 'Automatic';

  @override
  String get glassSettings => 'Glass & blur';

  @override
  String get splashIcon => 'App icon on launch screen';

  @override
  String get splashIconSubtitle => 'Off: a blank screen while the app opens';

  @override
  String get liquidGlassOn => 'Liquid glass on';

  @override
  String get liquidScopeAll => 'Everything';

  @override
  String get liquidScopeControls => 'Nav bar and buttons';

  @override
  String get liquidScopeNavbar => 'Nav bar only';

  @override
  String get glassExperimentalNote =>
      'Liquid glass is experimental and the heaviest style: it needs even more graphics power than Edge glow, which is already demanding. If scrolling stutters, try Nav bar only or Glass effect › Automatic, or go back to Edge glow. On slower phones, Display & effects › Reduce visual effects runs smoothest.';

  @override
  String get callsFromOtherApps => 'Calls from other apps';

  @override
  String get callsFromOtherAppsSubtitle =>
      'Show WhatsApp and other apps\' calls in Recents';

  @override
  String get manageContactsSubtitle =>
      'Display, save location, import and export, SIM, duplicates';

  @override
  String get googleContactsSync => 'Google Contacts sync';

  @override
  String get googleContactsSyncSubtitle =>
      'Which accounts sync, and backing up phone contacts';

  @override
  String get defaultApps => 'Default apps';

  @override
  String get notifications => 'Notifications';

  @override
  String get setupTitle => 'Set One Dialer as your default phone app';

  @override
  String get setupBody =>
      'Needed to make and answer calls, show your call history and contacts, and block numbers.';

  @override
  String get settingUp => 'Setting up…';

  @override
  String get setupDisclosure =>
      'One Dialer uses Phone to make and manage calls on your SIMs, Call history for Recents and missed calls, Contacts for names, photos and search, and Notifications for incoming, ongoing and missed calls. Your calls, call history and contacts never leave your phone. Crash reports (no personal data) help fix bugs.';

  @override
  String get installedDirectly => 'Installed directly';

  @override
  String get anotherAppStore => 'Another app store';

  @override
  String aboutApp(String app) {
    return 'About $app';
  }

  @override
  String get updateAvailable => 'Update available';

  @override
  String get versionUpToDate => 'Version up to date';

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String get checking => 'Checking…';

  @override
  String get version => 'Version';

  @override
  String get build => 'Build';

  @override
  String get installedFrom => 'Installed from';

  @override
  String get device => 'Device';

  @override
  String get androidVersion => 'Android version';

  @override
  String get openSourceLicences => 'Open source licences';

  @override
  String get copyrightNotice =>
      'Copyright (C) 2026 Syed Arham Raza\nFree software under the GNU General Public License v3.0, with no warranty';

  @override
  String get changelog => 'Changelog';

  @override
  String installedOn(String date) {
    return 'Installed $date';
  }

  @override
  String get earlierVersions => 'Earlier versions';

  @override
  String get aboutThisUpdate => 'About this update';

  @override
  String get reportLag => 'Report lag';

  @override
  String get reportLagMessage =>
      'Send recent performance timings, screen and action names, and device details to help find slowdowns. Phone numbers, contacts and messages are not included.';

  @override
  String get sendReport => 'Send report';

  @override
  String get reportUnavailable =>
      'Reporting unavailable or recently requested. Try again in a minute.';

  @override
  String get reportQueued => 'Report queued';

  @override
  String reportQueuedMessage(String id) {
    return 'Your report is saved for upload when reporting is available. Share this ID with your feedback:\\n\\n$id';
  }

  @override
  String get copy => 'Copy';

  @override
  String get paste => 'Paste';

  @override
  String get copyId => 'Copy ID';

  @override
  String get reportIdCopied => 'Report ID copied';

  @override
  String get editSpeedDial => 'Edit speed dial';

  @override
  String get clearNumber => 'Clear number';

  @override
  String get changeNumber => 'Change number';

  @override
  String get numberCopied => 'Number copied';

  @override
  String get noEmailApp => 'No email app found';

  @override
  String get noBrowser => 'No browser found';

  @override
  String get sendFeedback => 'Send feedback';

  @override
  String get feedbackTypeTitle => 'What\'s it about?';

  @override
  String get feedbackBug => 'Report a problem';

  @override
  String get feedbackIdea => 'Suggest an idea';

  @override
  String get feedbackQuestion => 'Ask a question';

  @override
  String get feedbackBugBody =>
      'What happened?\n\n\nWhat did you expect to happen?\n\n\nSteps to make it happen again:\n\n\nDoes it happen every time?\n\n\nA screen recording or screenshot helps a lot.';

  @override
  String get developer => 'Developer';

  @override
  String get joinDiscord => 'Join the One Dialer Discord';

  @override
  String get joinDiscordSubtitle => 'Help, bug reports, ideas and news';

  @override
  String get downloadStopped =>
      'The download stopped. Try again when you\'re connected.';

  @override
  String get couldNotInstallUpdate =>
      'Couldn\'t install the update. Try again.';

  @override
  String get updateCancelled =>
      'Update cancelled. You can download it any time from here.';

  @override
  String get noInternet => 'No internet connection. Connect and try again.';

  @override
  String get couldNotDownloadUpdate =>
      'Couldn\'t download the update. Try again.';

  @override
  String get softwareInformation => 'Software information';

  @override
  String get autoDownload => 'Auto download';

  @override
  String get downloadAndInstall => 'Download and install';

  @override
  String get installAndRestart => 'Install and restart';

  @override
  String get tryAgain => 'Try again';

  @override
  String get downloading => 'Downloading…';

  @override
  String get noNetwork => 'No network connection';

  @override
  String get notFromPlay =>
      'Updates come from Google Play. This copy wasn\'t installed from Play.';

  @override
  String get notFromPlayTitle => 'Not from Google Play';

  @override
  String get notFromPlayWarning =>
      'This copy wasn\'t installed from Google Play, so it won\'t get updates and may have been changed. You can keep using it, or get the official version from the beta.';

  @override
  String get keepUsing => 'Keep using';

  @override
  String get getOfficialVersion => 'Get the official version';

  @override
  String get couldNotReachPlay => 'Couldn\'t reach Google Play';

  @override
  String get softwareVersion => 'Software version';

  @override
  String get closedBeta => 'Closed beta';

  @override
  String get newVersionAvailable => 'A new version is available';

  @override
  String get autoDownloadExplainer =>
      'When One Dialer checks Google Play for updates as you open it. Updates only install when you tap Download and install.';

  @override
  String get autoUpdateNeverSubtitle => 'Only when you tap Check for updates';

  @override
  String get autoUpdateAlwaysSubtitle => 'Checking uses very little data';

  @override
  String get autoUpdateNever => 'Never';

  @override
  String get autoUpdateWifiOnly => 'Using Wi-Fi only';

  @override
  String get autoUpdateAlways => 'Using Wi-Fi or mobile data';

  @override
  String get displayAndEffects => 'Display & effects';

  @override
  String get keypadAndRecents => 'Keypad & recents';

  @override
  String get logIncoming => 'Incoming';

  @override
  String get logOutgoing => 'Outgoing';

  @override
  String get logMissed => 'Missed';

  @override
  String get logRejected => 'Rejected';

  @override
  String get logBlocked => 'Blocked';

  @override
  String logRangFor(String type, String duration) {
    return '$type (Rang for $duration)';
  }

  @override
  String get record => 'Record';

  @override
  String get stopRecording => 'Stop recording';

  @override
  String get recordSetUpFirst => 'Record (set up in Settings)';

  @override
  String get recordingNow => 'Recording';

  @override
  String get callRecording => 'Call recording';

  @override
  String get recorderApp => 'One Recorder';

  @override
  String get recorderBothSides => 'Records both sides of your calls';

  @override
  String get recorderNeedsSetup => 'Set up both sides in One Recorder';

  @override
  String get recorderHelperStopped =>
      'Both sides is paused: start the helper in One Recorder';

  @override
  String get recorderUntrusted =>
      'The recorder works only with One Dialer from Google Play. Install it from Play, or update both apps.';

  @override
  String get recordingConsentTitle => 'Before you record';

  @override
  String get recordingConsentBody =>
      'Recording laws differ by country, and some need everyone on the call to agree. You\'re responsible for telling the other person and getting their consent. Recordings stay on this phone and are never uploaded.';

  @override
  String get recordingConsentAccept => 'I understand';

  @override
  String get recordings => 'Recordings';

  @override
  String get noRecordings => 'No recordings yet';

  @override
  String get noRecordingsSubtitle =>
      'Tap ⋮ › Record on the call screen during a call';

  @override
  String get deleteAllRecordings => 'Delete all recordings';

  @override
  String get deleteAllRecordingsTitle => 'Delete all recordings?';

  @override
  String get deleteAllRecordingsMessage => 'They can\'t be recovered.';

  @override
  String get recordingNotSetUp => 'Calls aren\'t being recorded';

  @override
  String get recordingNotSetUpSubtitle =>
      'Auto-record is on, but One Recorder isn\'t set up';

  @override
  String get rename => 'Rename';

  @override
  String get star => 'Star';

  @override
  String get unstar => 'Unstar';

  @override
  String get filterStarred => 'Starred';

  @override
  String get filterUnknown => 'Unknown';

  @override
  String get saveToPhone => 'Save to phone';

  @override
  String get searchRecordings => 'Search recordings';

  @override
  String get renameRecording => 'Rename recording';

  @override
  String recordingsSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recordings saved to Recordings/One Dialer',
      one: 'Saved to Recordings/One Dialer',
    );
    return '$_temp0';
  }

  @override
  String get recordingSaveFailed => 'Couldn\'t save to the phone';

  @override
  String deleteRecordings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count recordings?',
      one: 'Delete this recording?',
    );
    return '$_temp0';
  }

  @override
  String get noMatchingRecordings => 'No matching recordings';

  @override
  String get addContact => 'Add contact';

  @override
  String get autoRecord => 'Auto-record';

  @override
  String get autoRecordOff => 'Off';

  @override
  String get autoRecordAll => 'All calls';

  @override
  String get autoRecordUnknown => 'Unknown numbers';

  @override
  String get autoRecordContacts => 'Selected contacts';

  @override
  String get recordTheseContacts => 'Contacts to record';

  @override
  String get neverRecord => 'Never record';

  @override
  String get neverRecordSubtitle => 'Contacts auto-record always skips';

  @override
  String get storageUsed => 'Space used';

  @override
  String get autoDelete => 'Auto-delete';

  @override
  String get autoDeleteSubtitle => 'Starred recordings are always kept';

  @override
  String get autoDeleteNever => 'Never';

  @override
  String autoDeleteDays(int days) {
    return 'After $days days';
  }

  @override
  String get imeiTitle => 'IMEI';

  @override
  String get imeiUnavailable =>
      'Android doesn\'t let apps show the IMEI. You can find it in your phone\'s settings under About phone.';

  @override
  String get aboutPhone => 'About phone';

  @override
  String get glassStyleSubtitle =>
      'Liquid glass bends what\'s behind it but uses more power';

  @override
  String get darkModeEdgeGlowSubtitle =>
      'How brightly the glass edges glow in dark mode';

  @override
  String get liquidGlassOnSubtitle => 'Which parts of the app use liquid glass';

  @override
  String get navBarGlassSubtitle =>
      'Full refraction looks best; Light runs smoother';

  @override
  String get tapRecentCallSubtitle =>
      'What happens when you tap a call in Calls';

  @override
  String get callScreenEdgeGlowSubtitle =>
      'How brightly the call buttons\' glass edges glow';

  @override
  String get answerButtonsSubtitle =>
      'Answer style, effects, button labels, photo, background';

  @override
  String get incomingCallsSubtitle =>
      'Banner or full screen, announce caller, flash';

  @override
  String get answerEndCallsSubtitle =>
      'Vibration, auto-answer, SMS replies, speaker';

  @override
  String get sectionCalls => 'Calls';

  @override
  String get sectionMakingCalls => 'Making calls';

  @override
  String get sectionBlocking => 'Privacy and blocking';

  @override
  String get sectionDisplay => 'Display';

  @override
  String get sectionSystem => 'Contacts and system';

  @override
  String get androidSettings => 'Android settings';

  @override
  String get callRecordingSubtitle => 'Auto-record, recordings, auto-delete';

  @override
  String get blockAndFilterSubtitle => 'Blocklist, unknown and private numbers';

  @override
  String get contactsSettingsSubtitle => 'Which contacts show, Google sync';

  @override
  String get androidSettingsSubtitle => 'Notifications, default apps, carrier';

  @override
  String get searchSettings => 'Search settings';

  @override
  String get carrierSettingsSubtitle =>
      'Call forwarding, call waiting and caller ID';

  @override
  String get callBackground => 'Call background';

  @override
  String get callBackgroundAllSubtitle =>
      'For every call, unless a contact has its own';

  @override
  String get callBackgroundDefault => 'Default';

  @override
  String get callBackgroundColour => 'Colour';

  @override
  String get callBackgroundPhoto => 'Photo';

  @override
  String get callBackgroundAurora => 'Aurora';

  @override
  String get callBackgroundAuto => 'Auto';

  @override
  String get callBackgroundAutoNote =>
      'Auto: every caller gets their own colours, from their contact photo or their name.';

  @override
  String get callBackgroundColourNote => 'Every call uses this colour.';

  @override
  String get callBackgroundChangePhoto => 'Change photo';

  @override
  String get callBackgroundPhotoBackupNote =>
      'Photos are saved only on this phone. To keep them after reinstalling One Dialer or on a new phone,';

  @override
  String get callBackgroundPhotoBackupLink => 'back up your settings';

  @override
  String get callBackgroundSoft => 'Blur & dim';

  @override
  String get callBackgroundSoftSubtitle => 'Softens the photo behind the call';

  @override
  String get callBackgroundContactPhoto => 'Contact\'s photo';

  @override
  String get callBackgroundContactPhotoSubtitle =>
      'Android keeps contact photos small; choose a photo for a sharper one';

  @override
  String get callBackgroundSameAsAll => 'Same as all calls';

  @override
  String get callBackgroundAllNote =>
      'A contact with their own call background, set on their contact page, uses it instead.';

  @override
  String get callBackgroundContactNote =>
      'Used for this contact instead of the call background for all calls.';

  @override
  String get backUpRestore => 'Back up & restore';

  @override
  String get backUpRestoreSubtitle =>
      'Settings, call notes and backgrounds in one file';

  @override
  String get backUpNow => 'Back up now';

  @override
  String lastBackup(String time) {
    return 'Last backup: $time';
  }

  @override
  String get backupNever => 'Not backed up yet';

  @override
  String get restoreBackup => 'Restore';

  @override
  String get restoreBackupSubtitle => 'Pick a backup file';

  @override
  String get autoBackup => 'Auto backup';

  @override
  String get backupFrequency => 'Frequency';

  @override
  String get backupEveryDay => 'Every day';

  @override
  String get backupEvery3Days => 'Every 3 days';

  @override
  String get backupEveryWeek => 'Every week';

  @override
  String get backupEveryMonth => 'Every month';

  @override
  String get backupLocation => 'Location';

  @override
  String get backupLocationNone => 'Choose a folder; Documents is a good place';

  @override
  String get backupFailed =>
      'The last backup failed. Tap Location to choose the folder again.';

  @override
  String get backupFootnote =>
      'Your settings, speed dial, call notes and call backgrounds with their photos, in one file that each backup replaces. Auto backup runs when you open One Dialer or a call ends.';

  @override
  String get backedUp => 'Backed up';

  @override
  String get couldNotBackUp => 'Couldn\'t back up to that folder';

  @override
  String get importSettingsTitle => 'Replace your settings?';

  @override
  String get importSettingsMessage =>
      'Your settings, speed dial, call notes and call backgrounds are replaced by the ones in the file. One Dialer then restarts.';

  @override
  String get importSettingsInCall =>
      'Settings can\'t be imported during a call';

  @override
  String get notASettingsFile => 'This isn\'t a One Dialer settings file';

  @override
  String endHeldCall(String name) {
    return 'End call with $name';
  }

  @override
  String get fullScreenAsk =>
      'Incoming calls only show in the notification shade. On the next page, turn on full-screen notifications for One Dialer. If it already looks on, turn it off and on again.';

  @override
  String get xiaomiPopupsAsk =>
      'Incoming calls can\'t open the call screen. On the next page, under Other permissions, allow Show on Lock screen and Display pop-up windows while running in the background.';

  @override
  String get notNow => 'Not now';

  @override
  String get vipCalls => 'VIP calls';

  @override
  String get vipCallsSubtitle => 'Ring even on Silent or Vibrate';

  @override
  String get vipRing => 'Ring on Silent for VIPs';

  @override
  String get vipRingSubtitle =>
      'Ring even on Silent or Vibrate, then switch back';

  @override
  String get vipFavourites => 'Include favourites';

  @override
  String get vipFavouritesSubtitle => 'Your starred contacts count as VIPs';

  @override
  String get vipContacts => 'VIP contacts';

  @override
  String get vipNeedsAccess => 'VIP calls can\'t ring on Silent';

  @override
  String get vipNeedsAccessSubtitle =>
      'Allow call screening and Do Not Disturb access';

  @override
  String get vipDndHint =>
      'With Do Not Disturb on, allow starred contacts in its settings.';

  @override
  String get rowCallButton => 'Call button on rows';

  @override
  String get rowCallButtonSubtitle => 'A call button on every row in Calls';

  @override
  String get swipeToCall => 'Swipe to call or message';

  @override
  String get swipeToCallSubtitle =>
      'Swipe a row right to call, left to message';

  @override
  String get clearDefault => 'Clear default';

  @override
  String get swipeStyle => 'Swipe style';

  @override
  String get swipeStylePill => 'Glass button';

  @override
  String get swipeStyleFlat => 'Flat';

  @override
  String get quickCalling => 'Quick calling';

  @override
  String get quickCallingSubtitle => 'What a tap or swipe on a call does';

  @override
  String get useRecentSim => 'Use the recent SIM';

  @override
  String get simSameAsPhone => 'Same as phone';

  @override
  String alwaysSim(Object sim) {
    return 'Always $sim';
  }

  @override
  String get keypadSimButtons => 'Two Call buttons';

  @override
  String get keypadSimButtonsSubtitle =>
      'One for each SIM, instead of a single Call button';

  @override
  String get keypadSimButtonsOneSim => 'Only on phones with two SIMs';

  @override
  String get simpleKeypad => 'Simple keypad';

  @override
  String get keypadStyleButtons => 'Buttons';

  @override
  String get keypadStyleSimple => 'Simple';

  @override
  String get keypadSettings => 'Keypad';

  @override
  String get keypadSettingsSubtitle =>
      'Two Call buttons, simple keypad, speed dial';

  @override
  String get phoneDefaultSim => 'Phone\'s default SIM';

  @override
  String get simRulesHint =>
      'A contact\'s own SIM, set on their page, always comes first.';

  @override
  String get callButtonStyle => 'Call button style';

  @override
  String get callButtonTint => 'Soft tint';

  @override
  String get callButtonGlyph => 'Glyph only';

  @override
  String get callButtonLit => 'Green circle';

  @override
  String get tapAlreadyCalls => 'Tapping a call already calls';

  @override
  String get simCards => 'SIM cards';

  @override
  String get groupByContact => 'Group by contact';

  @override
  String get dontGroupByContact => 'Don\'t group by contact';

  @override
  String get keypadAndContacts => 'Keypad and contacts';

  @override
  String get swipeToCallSim => 'Swipe to call';

  @override
  String get sameAsKeypad => 'Same as keypad and contacts';

  @override
  String get tapSimUnused =>
      'Used only when Tap a recent call is set to Call, in Quick calling';

  @override
  String get swipeSimUnused =>
      'Used only when Swipe to call is on, in Quick calling';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingLookTitle => 'Make it yours';

  @override
  String get onboardingLookBody =>
      'Pick the app\'s language and whether it\'s light or dark.';

  @override
  String get onboardingAnswerTitle => 'Answering calls';

  @override
  String get onboardingAnswerBody =>
      'Choose how incoming calls look and how you answer them.';

  @override
  String get onboardingHealthTitle => 'Ready for calls';

  @override
  String get onboardingHealthBody =>
      'Incoming calls need these from Android. Tap one to fix it.';

  @override
  String get onboardingAllSet => 'All set';

  @override
  String get onboardingCallingTitle => 'Making calls';

  @override
  String get onboardingCallingBody =>
      'Choose the SIM for calls and what a tap or swipe on a call does.';

  @override
  String get mergeDuplicatedNames => 'Merge duplicated names';

  @override
  String get mergeDuplicatedNumbers => 'Merge duplicated numbers';

  @override
  String get manuallyMergeDuplicates => 'Manually merge duplicates';

  @override
  String get sameNumberContacts => 'Contacts with the same number';

  @override
  String get sameNameContacts => 'Contacts with the same name';

  @override
  String groupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups',
      one: '1 group',
    );
    return '$_temp0';
  }

  @override
  String get mergeManually => 'Merge manually';

  @override
  String get manualMergingDetails => 'Manual merging details';

  @override
  String get nameRequired => 'Name (required)';

  @override
  String get numbersSelectMany => 'Number (can select more than one)';

  @override
  String mergeDeletesNumbers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The $count unticked numbers will be deleted from the contact.',
      one: 'The unticked number will be deleted from the contact.',
    );
    return '$_temp0';
  }

  @override
  String get blockCalls => 'Block calls';

  @override
  String get blocklist => 'Blocklist';

  @override
  String get blocklistSubtitle => 'Numbers that are always blocked';

  @override
  String get allowlist => 'Allowlist';

  @override
  String get allowlistSubtitle => 'Numbers that are never blocked';

  @override
  String get none => 'None';

  @override
  String get noNumbers => 'No numbers';

  @override
  String get blockByPrefix => 'Block by prefix';

  @override
  String get numberPrefix => 'Number prefix, e.g. 0300';

  @override
  String startsWith(String prefix) {
    return 'Starts with $prefix';
  }

  @override
  String removeFromBlocklist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remove $count numbers from the blocklist?',
      one: 'Remove 1 number from the blocklist?',
    );
    return '$_temp0';
  }

  @override
  String removeFromAllowlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remove $count numbers from the allowlist?',
      one: 'Remove 1 number from the allowlist?',
    );
    return '$_temp0';
  }

  @override
  String searchContactNumbers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Search within $count contact numbers',
      one: 'Search within 1 contact number',
    );
    return '$_temp0';
  }

  @override
  String get unofficialBuildTitle => 'Unofficial build';

  @override
  String get unofficialBuildCredit =>
      'Based on One Dialer by Syed Arham Raza, github.com/syedarhamraza/one-dialer';

  @override
  String get unofficialBuildNotice =>
      'Unofficial build. Based on One Dialer by Syed Arham Raza, github.com/syedarhamraza/one-dialer';

  @override
  String mergeAll(String count) {
    return 'Merge all ($count)';
  }

  @override
  String mergeGroupsTitle(String count, String groups) {
    return 'Merge $count contacts into $groups?';
  }

  @override
  String get mergeGroupsMessage =>
      'Each group becomes one contact, with all its numbers and details.';

  @override
  String get privacySecurity => 'Privacy & security';

  @override
  String get privacySecuritySubtitle => 'App lock, private vault';

  @override
  String get appLock => 'App lock';

  @override
  String get appLockSubtitle =>
      'Ask for your fingerprint, face or screen lock to open One Dialer';

  @override
  String get appLockNeedsScreenLock =>
      'Set a screen lock in your phone\'s settings first';

  @override
  String get appLockCalls =>
      'Calls still ring and can be answered while the app is locked.';

  @override
  String get lockAfter => 'Lock';

  @override
  String get lockImmediately => 'Immediately';

  @override
  String get lockAfterOneMinute => 'After 1 minute';

  @override
  String get lockAfterFiveMinutes => 'After 5 minutes';

  @override
  String get appLocked => 'One Dialer is locked';

  @override
  String get unlock => 'Unlock';

  @override
  String get unlockOneDialer => 'Unlock One Dialer';

  @override
  String get privateVault => 'Private vault';

  @override
  String get privateVaultSubtitle =>
      'Contacts and calls that only One Dialer can see';

  @override
  String get unlockPrivateVault => 'Unlock private vault';

  @override
  String get moveToVault => 'Move to private vault';

  @override
  String moveToVaultTitle(String name) {
    return 'Move $name to the private vault?';
  }

  @override
  String get moveToVaultMessage =>
      'The contact and its call history leave your phone\'s contacts and call log, so other apps can\'t see them. Calls from it still ring and show its name.';

  @override
  String get move => 'Move';

  @override
  String get movedToVault => 'Moved to private vault';

  @override
  String get moveOutOfVault => 'Move back to contacts';

  @override
  String get movedOutOfVault => 'Moved back to contacts';

  @override
  String get couldNotOpenVault => 'Couldn\'t update the private vault';

  @override
  String get deleteFromVaultMessage =>
      'Deletes the contact and its calls from the vault for good.';

  @override
  String get vaultEmpty =>
      'No private contacts yet. Open a contact and choose ⋮ › Move to private vault.';

  @override
  String get vaultCalls => 'Call history';

  @override
  String get vaultImport => 'Import into vault';

  @override
  String get vaultExportMessage =>
      'The exported file isn\'t encrypted: anyone who has it can read these contacts.';

  @override
  String get vaultUninstallNote =>
      'The vault is kept only on this phone, encrypted, and is never backed up. Uninstalling One Dialer or clearing its data deletes it, so export it first.';

  @override
  String get appLockedHint =>
      'Use your fingerprint, face or screen lock to open it';
}
