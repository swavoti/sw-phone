// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get languageName => 'العربية';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get dismiss => 'تجاهل';

  @override
  String get dismissMenu => 'إغلاق القائمة';

  @override
  String get share => 'مشاركة';

  @override
  String get more => 'المزيد';

  @override
  String get back => 'رجوع';

  @override
  String get soon => 'قريباً';

  @override
  String get all => 'الكل';

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String get deselectAll => 'إلغاء تحديد الكل';

  @override
  String get selectItems => 'تحديد عناصر';

  @override
  String get search => 'بحث';

  @override
  String get searchContacts => 'البحث في جهات الاتصال';

  @override
  String get clear => 'مسح';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get searchByVoice => 'البحث الصوتي';

  @override
  String get scrollToTop => 'العودة للأعلى';

  @override
  String dateWheelDay(String day) {
    return 'اليوم $day';
  }

  @override
  String dateWheelYear(String year) {
    return 'السنة $year';
  }

  @override
  String get navCalls => 'المكالمات';

  @override
  String get navContacts => 'جهات الاتصال';

  @override
  String get returnToCall => 'العودة إلى المكالمة';

  @override
  String get createContact => 'إنشاء جهة اتصال';

  @override
  String get showKeypad => 'إظهار لوحة الأرقام';

  @override
  String get settingsLanguageHeader => 'اللغة';

  @override
  String get settingsAppLanguage => 'لغة التطبيق';

  @override
  String get settingsAppLanguageSubtitle => 'يغيّر لغة هذا التطبيق فقط';

  @override
  String get settingsLanguageSystem => 'نفس لغة الهاتف';

  @override
  String get settingsAndroidLanguage => 'إعدادات لغة أندرويد';

  @override
  String get settingsAndroidLanguageSubtitle => 'اختر اللغة من إعدادات أندرويد';

  @override
  String get keypadLatinLetters => 'إظهار ABC على لوحة الأرقام';

  @override
  String get call => 'اتصال';

  @override
  String get message => 'رسالة';

  @override
  String get add => 'إضافة';

  @override
  String get block => 'حظر';

  @override
  String get unblock => 'إلغاء الحظر';

  @override
  String get settings => 'الإعدادات';

  @override
  String get notes => 'الملاحظات';

  @override
  String get moreOptions => 'خيارات أخرى';

  @override
  String get voicemail => 'البريد الصوتي';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours س $minutes د';
  }

  @override
  String durationMinutesSeconds(String minutes, String seconds) {
    return '$minutes د $seconds ث';
  }

  @override
  String durationSeconds(String seconds) {
    return '$seconds ث';
  }

  @override
  String get privateNumber => 'رقم خاص';

  @override
  String appVideo(String app) {
    return 'فيديو $app';
  }

  @override
  String videoCallOnApp(String app) {
    return 'مكالمة فيديو على $app';
  }

  @override
  String callOnApp(String app) {
    return 'مكالمة على $app';
  }

  @override
  String get callTypeOutgoing => 'مكالمة صادرة';

  @override
  String get callTypeMissed => 'مكالمة فائتة';

  @override
  String get callTypeRejected => 'مكالمة مرفوضة';

  @override
  String get callTypeBlocked => 'مكالمة محظورة';

  @override
  String get callTypeVoicemail => 'بريد صوتي';

  @override
  String get callNotConnected => '(لم يتم الاتصال)';

  @override
  String get callTypeIncoming => 'مكالمة واردة';

  @override
  String get speedDialNoNumber => 'لا يوجد رقم للاتصال السريع';

  @override
  String speedDialAssignPrompt(String digit) {
    return 'تعيين جهة اتصال للمفتاح $digit؟';
  }

  @override
  String get assign => 'تعيين';

  @override
  String get couldNotPlaceCall => 'تعذّر إجراء المكالمة';

  @override
  String get keypadNumberEmpty => 'الرقم فارغ. اضغط مطولاً للصق';

  @override
  String keypadNumber(String number) {
    return 'الرقم $number';
  }

  @override
  String get keypadZeroHint => '0، اضغط مطولاً لإدخال +';

  @override
  String get keypadVoicemailHint => '1، اضغط مطولاً للبريد الصوتي';

  @override
  String keypadDigitHint(String digit) {
    return '$digit، اضغط مطولاً للاتصال السريع';
  }

  @override
  String get hideKeypad => 'إخفاء لوحة الأرقام';

  @override
  String callWithSim(String slot, String sim) {
    return 'اتصال بالشريحة $slot، $sim';
  }

  @override
  String get keypadDeleteHint => 'حذف، اضغط مطولاً للمسح';

  @override
  String get addPause => 'إضافة توقف لمدة ثانيتين';

  @override
  String get addWait => 'إضافة انتظار';

  @override
  String get sendMessage => 'إرسال رسالة';

  @override
  String get speedDialNumbers => 'أرقام الاتصال السريع';

  @override
  String speedDialKey(String digit) {
    return 'الاتصال السريع $digit';
  }

  @override
  String get speedDial => 'الاتصال السريع';

  @override
  String get speedDialAssignContacts => 'تعيين جهات الاتصال';

  @override
  String speedDialRemoved(String name, String digit) {
    return 'تمت إزالة $name من $digit';
  }

  @override
  String get callLogs => 'سجل المكالمات';

  @override
  String get deleteCallHistory => 'حذف سجل المكالمات';

  @override
  String deleteCallsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count مكالمة؟',
      many: 'حذف $count مكالمة؟',
      few: 'حذف $count مكالمات؟',
      two: 'حذف المكالمتين؟',
      one: 'حذف المكالمة؟',
    );
    return '$_temp0';
  }

  @override
  String get deleteCallsMessage =>
      'سيتم حذف سجل المكالمات المحدد من هذا الهاتف.';

  @override
  String get couldNotDeleteCalls => 'تعذّر حذف سجل المكالمات. حاول مرة أخرى.';

  @override
  String get couldNotDeleteContacts => 'تعذّر حذف جهات الاتصال. حاول مرة أخرى.';

  @override
  String get showAllCalls => 'إظهار كل المكالمات';

  @override
  String get showAppCallsOnly => 'إظهار مكالمات التطبيقات فقط';

  @override
  String get showBlockedCalls => 'إظهار المكالمات المحظورة';

  @override
  String get hideBlockedCalls => 'إخفاء المكالمات المحظورة';

  @override
  String blockNumberTitle(String number) {
    return 'حظر $number؟';
  }

  @override
  String blockNumbersTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حظر $count رقم؟',
      many: 'حظر $count رقماً؟',
      few: 'حظر $count أرقام؟',
      two: 'حظر رقمين؟',
      one: 'حظر رقم واحد؟',
    );
    return '$_temp0';
  }

  @override
  String get blockNumbersMessage => 'لن تصلك مكالمات من الأرقام المحظورة.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count',
    );
    return '$_temp0';
  }

  @override
  String get recentsSetDefaultMessage =>
      'عيّن Dialer كتطبيق الهاتف الافتراضي لعرض المكالمات الأخيرة';

  @override
  String get setAsDefault => 'تعيين كافتراضي';

  @override
  String get recentsNoAppCalls => 'لا توجد مكالمات تطبيقات';

  @override
  String get recentsNoRecentCalls => 'لا توجد مكالمات أخيرة';

  @override
  String get recentsNoMissedCalls => 'لا توجد مكالمات فائتة';

  @override
  String get recentsFilterMissed => 'الفائتة';

  @override
  String get addToContacts => 'إضافة إلى جهات الاتصال';

  @override
  String get callDetails => 'تفاصيل المكالمة';

  @override
  String contactLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'mobile': 'جوال',
      'home': 'المنزل',
      'work': 'العمل',
      'workMobile': 'جوال العمل',
      'main': 'الرئيسي',
      'phone': 'هاتف',
      'faxHome': 'فاكس المنزل',
      'faxWork': 'فاكس العمل',
      'faxOther': 'فاكس آخر',
      'pager': 'جهاز النداء',
      'workPager': 'نداء العمل',
      'school': 'المدرسة',
      'car': 'السيارة',
      'companyMain': 'الرئيسي للشركة',
      'callback': 'معاودة الاتصال',
      'assistant': 'المساعد',
      'birthday': 'عيد الميلاد',
      'anniversary': 'ذكرى سنوية',
      'homepage': 'الصفحة الرئيسية',
      'blog': 'مدونة',
      'profile': 'الملف الشخصي',
      'brother': 'أخ',
      'sister': 'أخت',
      'child': 'ابن/ابنة',
      'father': 'أب',
      'mother': 'أم',
      'parent': 'والد/والدة',
      'friend': 'صديق',
      'manager': 'مدير',
      'partner': 'شريك',
      'relative': 'قريب',
      'spouse': 'زوج/زوجة',
      'domesticPartner': 'شريك الحياة',
      'referredBy': 'بتوصية من',
      'other': 'آخر',
    });
    return '$_temp0';
  }

  @override
  String addressLabel(String label) {
    return 'عنوان $label';
  }

  @override
  String get accountSamsung => 'حساب سامسونج';

  @override
  String get accountSimServiceNumbers => 'أرقام خدمة الشريحة';

  @override
  String get accountSimCard => 'شريحة SIM';

  @override
  String get accountThisDevice => 'هذا الجهاز';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهة اتصال',
      many: '$count جهة اتصال',
      few: '$count جهات اتصال',
      two: 'جهتا اتصال',
      one: 'جهة اتصال واحدة',
    );
    return '$_temp0';
  }

  @override
  String get justOnce => 'مرة واحدة فقط';

  @override
  String get close => 'إغلاق';

  @override
  String get ok => 'حسناً';

  @override
  String get edit => 'تعديل';

  @override
  String get video => 'فيديو';

  @override
  String get videoCallMark => 'مكالمة فيديو';

  @override
  String get wifiCallMark => 'مكالمة Wi-Fi';

  @override
  String get volteCall => 'مكالمة VoLTE';

  @override
  String get vonrCall => 'مكالمة صوتية 5G';

  @override
  String get remove => 'إزالة';

  @override
  String get custom => 'مخصص';

  @override
  String get allow => 'السماح';

  @override
  String get select => 'تحديد';

  @override
  String get merge => 'دمج';

  @override
  String get import => 'استيراد';

  @override
  String get qrScanHint => 'امسح الرمز بكاميرا الهاتف لإضافة جهة الاتصال هذه';

  @override
  String deleteContactTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get deleteContactMessage =>
      'ستتم إزالة جهة الاتصال هذه من هذا الهاتف ومن حساباتها.';

  @override
  String get shareVcf => 'ملف vCard ‏(VCF)';

  @override
  String get shareText => 'نص';

  @override
  String get qrCode => 'رمز QR';

  @override
  String get blockContact => 'حظر جهة الاتصال';

  @override
  String get unblockContact => 'إلغاء حظر جهة الاتصال';

  @override
  String get askEveryTime => 'اسأل في كل مرة';

  @override
  String get contactNotFound => 'جهة الاتصال غير موجودة';

  @override
  String get addToFavourites => 'إضافة إلى المفضلة';

  @override
  String get removeFromFavourites => 'إزالة من المفضلة';

  @override
  String get defaultNumber => 'افتراضي';

  @override
  String get ringtone => 'نغمة الرنين';

  @override
  String get organization => 'العمل';

  @override
  String get website => 'الموقع الإلكتروني';

  @override
  String get simForCalls => 'شريحة SIM للمكالمات';

  @override
  String get storageLocations => 'مواقع التخزين';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get selectContact => 'اختيار جهة اتصال';

  @override
  String get noMatchingContacts => 'لا توجد جهات اتصال مطابقة';

  @override
  String get noCallsWithContact => 'لا توجد مكالمات مع جهة الاتصال هذه بعد';

  @override
  String get unlink => 'فصل الربط';

  @override
  String get unlinkAll => 'فصل الكل';

  @override
  String deleteContactsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count جهة اتصال؟',
      many: 'حذف $count جهة اتصال؟',
      few: 'حذف $count جهات اتصال؟',
      two: 'حذف جهتي الاتصال؟',
      one: 'حذف جهة الاتصال؟',
    );
    return '$_temp0';
  }

  @override
  String get deleteContactsMessage =>
      'ستتم إزالتها من هذا الهاتف ومن حساباتها.';

  @override
  String get manageContacts => 'إدارة جهات الاتصال';

  @override
  String get reorderFavourites => 'إعادة ترتيب المفضلة';

  @override
  String get contactsAccessMessage =>
      'اسمح بالوصول إلى جهات الاتصال لعرضها هنا وإظهار الأسماء في المكالمات';

  @override
  String get alphabetIndex => 'فهرس الحروف';

  @override
  String get createNewContact => 'إنشاء جهة اتصال جديدة';

  @override
  String get updateExistingContact => 'تحديث جهة اتصال موجودة';

  @override
  String get customLabel => 'تسمية مخصصة';

  @override
  String get noContactsToExport => 'لا توجد جهات اتصال للتصدير';

  @override
  String get couldNotOpenFile => 'تعذّر فتح الملف';

  @override
  String get noContactsInFile => 'لا توجد جهات اتصال في هذا الملف';

  @override
  String importContactsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استيراد $count جهة اتصال؟',
      many: 'استيراد $count جهة اتصال؟',
      few: 'استيراد $count جهات اتصال؟',
      two: 'استيراد جهتي اتصال؟',
      one: 'استيراد جهة اتصال واحدة؟',
    );
    return '$_temp0';
  }

  @override
  String importContactsMessage(String account) {
    return 'سيتم حفظها في $account.';
  }

  @override
  String contactsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم استيراد $count جهة اتصال',
      many: 'تم استيراد $count جهة اتصال',
      few: 'تم استيراد $count جهات اتصال',
      two: 'تم استيراد جهتي الاتصال',
      one: 'تم استيراد جهة الاتصال',
    );
    return '$_temp0';
  }

  @override
  String get couldNotImportContacts => 'تعذّر استيراد جهات الاتصال هذه';

  @override
  String get showContactPhotos => 'إظهار الصورة الشخصية لجهة الاتصال';

  @override
  String get onlyContactsWithNumbers => 'عرض جهات الاتصال التي لها أرقام فقط';

  @override
  String get contactsToDisplay => 'جهات الاتصال المعروضة';

  @override
  String get sortBy => 'الترتيب حسب';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get lastName => 'اسم العائلة';

  @override
  String get nameFormat => 'تنسيق الاسم';

  @override
  String get firstNameFirst => 'الاسم الأول أولاً';

  @override
  String get lastNameFirst => 'اسم العائلة أولاً';

  @override
  String get defaultSaveLocation => 'موقع الحفظ الافتراضي';

  @override
  String get phoneDefault => 'افتراضي الهاتف';

  @override
  String get importContacts => 'استيراد جهات الاتصال';

  @override
  String get fromVcf => 'من ملف ‎.vcf';

  @override
  String get exportContacts => 'تصدير جهات الاتصال';

  @override
  String get asVcf => 'كملف ‎.vcf';

  @override
  String get simContacts => 'جهات اتصال شريحة SIM';

  @override
  String get mergeDuplicates => 'دمج جهات الاتصال المكررة';

  @override
  String get simReadError => 'تعذّرت قراءة شريحة SIM';

  @override
  String get simReading => 'جارٍ قراءة شريحة SIM…';

  @override
  String get simEmpty => 'لا توجد جهات اتصال على الشريحة';

  @override
  String get allSavedInContacts => 'الكل محفوظ في جهات الاتصال';

  @override
  String importToContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استيراد $count إلى جهات الاتصال',
    );
    return '$_temp0';
  }

  @override
  String mergeGroupTitle(String count) {
    return 'دمج $count من جهات الاتصال؟';
  }

  @override
  String mergeGroupMessage(String name) {
    return 'ستصبح جهة اتصال واحدة باسم $name، مع جميع أرقامها وتفاصيلها.';
  }

  @override
  String contactsMerged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم دمج $count جهة اتصال',
      many: 'تم دمج $count جهة اتصال',
      few: 'تم دمج $count جهات اتصال',
      two: 'تم دمج جهتي الاتصال',
      one: 'تم دمج جهات الاتصال',
    );
    return '$_temp0';
  }

  @override
  String get couldNotMergeContacts => 'تعذّر دمج جهات الاتصال هذه';

  @override
  String get noDuplicateContacts => 'لا توجد جهات اتصال مكررة';

  @override
  String get recentSearches => 'عمليات البحث الأخيرة';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get noResultsFound => 'لم يتم العثور على نتائج';

  @override
  String foundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم العثور على $count',
    );
    return '$_temp0';
  }

  @override
  String removeItem(String item) {
    return 'إزالة $item';
  }

  @override
  String get done => 'تم';

  @override
  String get discard => 'تجاهل';

  @override
  String get change => 'تغيير';

  @override
  String get contactReadOnly =>
      'حساب جهة الاتصال هذه للقراءة فقط، لذا لا يمكن تعديلها هنا';

  @override
  String get couldNotSaveContact => 'تعذّر حفظ جهة الاتصال';

  @override
  String alreadySavedAs(String number, String name) {
    return 'الرقم $number محفوظ مسبقاً باسم $name.';
  }

  @override
  String alreadyInContacts(String name) {
    return '$name موجود مسبقاً في جهات الاتصال.';
  }

  @override
  String get alreadyInContactsTitle => 'موجود مسبقاً في جهات الاتصال';

  @override
  String saveAnotherAnyway(String duplicate) {
    return '$duplicate هل تريد حفظ جهة اتصال أخرى على أي حال؟';
  }

  @override
  String get saveAnyway => 'حفظ على أي حال';

  @override
  String get saveOrDiscard => 'حفظ تعديلاتك؟';

  @override
  String get couldNotLoadContactRetry =>
      'تعذّر تحميل جهة الاتصال. أعد المحاولة';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get addEmail => 'إضافة بريد إلكتروني';

  @override
  String get addWebsite => 'إضافة موقع إلكتروني';

  @override
  String get relationships => 'العلاقات';

  @override
  String get addRelationship => 'إضافة علاقة';

  @override
  String get showLess => 'إظهار أقل';

  @override
  String get showMore => 'إظهار المزيد';

  @override
  String get newContact => 'جهة اتصال جديدة';

  @override
  String get addToExistingContact => 'إضافة إلى جهة اتصال موجودة';

  @override
  String get editContact => 'تعديل جهة الاتصال';

  @override
  String get couldNotLoadAccounts => 'تعذّر تحميل الحسابات';

  @override
  String get loadingAccounts => 'جارٍ تحميل الحسابات…';

  @override
  String saveToAccount(String account) {
    return 'حفظ في $account';
  }

  @override
  String get profilePicture => 'الصورة الشخصية';

  @override
  String get camera => 'الكاميرا';

  @override
  String get selectPhotos => 'اختيار صور';

  @override
  String get deleteProfilePicture => 'حذف الصورة الشخصية';

  @override
  String get couldNotOpenCamera => 'تعذّر فتح الكاميرا';

  @override
  String get couldNotOpenApp => 'تعذّر فتح التطبيق';

  @override
  String get followSystem => 'اتباع النظام';

  @override
  String get customRingtone => 'نغمة رنين مخصصة';

  @override
  String get fromFollowingAccount => 'من الحساب التالي';

  @override
  String get fewerNameFields => 'حقول اسم أقل';

  @override
  String get moreNameFields => 'حقول اسم أكثر';

  @override
  String get namePrefix => 'لقب قبل الاسم';

  @override
  String get middleName => 'الاسم الأوسط';

  @override
  String get nameSuffix => 'لقب بعد الاسم';

  @override
  String get name => 'الاسم';

  @override
  String get number => 'الرقم';

  @override
  String get workInfo => 'معلومات العمل';

  @override
  String get company => 'الشركة';

  @override
  String get jobTitle => 'المسمى الوظيفي';

  @override
  String get department => 'القسم';

  @override
  String get address => 'العنوان';

  @override
  String get street => 'الشارع';

  @override
  String get city => 'المدينة';

  @override
  String get stateProvince => 'الولاية/المحافظة';

  @override
  String get postalCode => 'الرمز البريدي';

  @override
  String get country => 'الدولة';

  @override
  String get addAddress => 'إضافة عنوان';

  @override
  String get importantDate => 'تاريخ مهم';

  @override
  String get importantDates => 'تواريخ مهمة';

  @override
  String get addImportantDate => 'إضافة تاريخ مهم';

  @override
  String get noGroupsInAccount => 'لا توجد مجموعات في هذا الحساب';

  @override
  String get groups => 'المجموعات';

  @override
  String get enterNumber => 'أدخل الرقم';

  @override
  String get chooseFromContacts => 'اختيار من جهات الاتصال';

  @override
  String get blockingNeedsScreeningRole =>
      'عيّن Dialer كتطبيق معرّف المتصل والرسائل المزعجة لحظر هذه المكالمات';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get blockAndFilter => 'الحظر والتصفية';

  @override
  String get blockingPaused => 'قواعد الحظر متوقفة';

  @override
  String get blockingPausedSubtitle =>
      'تطبيق آخر يفحص مكالماتك. اضغط ليتولى Dialer فحصها.';

  @override
  String get blockUnknown => 'حظر الأرقام المجهولة/الخاصة';

  @override
  String get blockUnknownSubtitle => 'المتصلون الذين يخفون أرقامهم';

  @override
  String get blockNonContacts =>
      'حظر المكالمات من أرقام غير موجودة في جهات الاتصال';

  @override
  String get blockNonContactsSubtitle => 'فقط جهات اتصالك يمكنها الاتصال بك';

  @override
  String get blockedNumbers => 'الأرقام المحظورة';

  @override
  String get blockedCalls => 'المكالمات المحظورة';

  @override
  String get addCall => 'إضافة مكالمة';

  @override
  String get note => 'ملاحظة';

  @override
  String get editNote => 'تعديل الملاحظة';

  @override
  String get videoCall => 'مكالمة فيديو (Meet)';

  @override
  String get switchToVideoCall => 'التحويل إلى مكالمة فيديو';

  @override
  String get carrierVideo => 'فيديو المشغّل';

  @override
  String get cameraNeeded => 'اسمح بالكاميرا لإجراء مكالمات الفيديو';

  @override
  String get answerAsVoice => 'الرد كمكالمة صوتية';

  @override
  String get videoRequest => 'التحويل إلى مكالمة فيديو؟';

  @override
  String get accept => 'قبول';

  @override
  String get switchToVoice => 'التحويل إلى مكالمة صوتية';

  @override
  String get cameraOff => 'إيقاف الكاميرا';

  @override
  String get cameraOn => 'تشغيل الكاميرا';

  @override
  String get flipCamera => 'قلب الكاميرا';

  @override
  String get swapVideos => 'تبديل الفيديوهات';

  @override
  String get incomingVideo => 'مكالمة فيديو';

  @override
  String get incomingVideoCall => 'مكالمة فيديو واردة';

  @override
  String get videoUnavailable => 'مكالمات الفيديو غير متاحة';

  @override
  String get networkUnreachable => 'تعذّر الوصول إلى الشبكة';

  @override
  String get networkBusy => 'الشبكة مشغولة';

  @override
  String get noService => 'لا توجد خدمة';

  @override
  String get voiceCall => 'مكالمة صوتية';

  @override
  String get mute => 'كتم الصوت';

  @override
  String get hold => 'تعليق';

  @override
  String get resume => 'استئناف';

  @override
  String get headset => 'سماعة الرأس';

  @override
  String get speaker => 'مكبّر الصوت';

  @override
  String get audioPhone => 'الهاتف';

  @override
  String get wiredHeadset => 'سماعة سلكية';

  @override
  String get endCall => 'إنهاء المكالمة';

  @override
  String get end => 'إنهاء';

  @override
  String get dialPad => 'لوحة الأرقام';

  @override
  String get callNote => 'ملاحظة المكالمة';

  @override
  String get callNoteHint => 'اكتب شيئاً لتتذكره من هذه المكالمة';

  @override
  String get conferenceCall => 'مكالمة جماعية';

  @override
  String get unknown => 'غير معروف';

  @override
  String get lineBusy => 'الخط مشغول';

  @override
  String get callDeclined => 'تم رفض المكالمة';

  @override
  String get callCancelled => 'تم إلغاء المكالمة';

  @override
  String get callFailed => 'فشلت المكالمة';

  @override
  String get callEnded => 'انتهت المكالمة';

  @override
  String get connected => 'متصل';

  @override
  String get calling => 'جارٍ الاتصال';

  @override
  String get onHold => 'معلّقة';

  @override
  String get phoneCall => 'مكالمة هاتفية';

  @override
  String get hdCall => 'مكالمة HD';

  @override
  String switchToOnHold(String name) {
    return 'التبديل إلى $name، المعلّقة';
  }

  @override
  String get switchCall => 'تبديل';

  @override
  String get declineWithSms => 'رد برسالة SMS';

  @override
  String get answer => 'رد';

  @override
  String get decline => 'رفض';

  @override
  String get answerVerb => 'الرد';

  @override
  String get declineVerb => 'الرفض';

  @override
  String swipeUpDownHint(String up, String down) {
    return 'اسحب للأعلى: $up، وللأسفل: $down';
  }

  @override
  String swipeUpHint(String action) {
    return 'اسحب للأعلى: $action';
  }

  @override
  String get effectsFull => 'تأثيرات كاملة';

  @override
  String get effectsReduced => 'تأثيرات مخفّضة';

  @override
  String get effectsOff => 'التأثيرات متوقفة';

  @override
  String get off => 'متوقف';

  @override
  String get always => 'دائماً';

  @override
  String get whenToAnnounce => 'متى يتم النطق';

  @override
  String get announceOnBluetooth => 'عند الاتصال بالبلوتوث';

  @override
  String get announceOnHeadphones => 'عند توصيل سماعات الرأس';

  @override
  String get incomingCallReminders => 'المكالمات الواردة';

  @override
  String get incomingFootnote => 'فقط للمكالمات التي تصل والهاتف غير مقفل.';

  @override
  String get banner => 'شريط';

  @override
  String get answerInBanner => 'إبقاء المكالمات المُجابة في الشريط';

  @override
  String get answerInBannerSubtitle => 'إبقاء المكالمة صغيرة أعلى الشاشة';

  @override
  String get fullScreen => 'ملء الشاشة';

  @override
  String get announceCalls => 'نطق المكالمات الواردة';

  @override
  String get announceCallsSubtitle => 'ينطق اسم المتصل أثناء الرنين';

  @override
  String get flashOnCall => 'إشعار بالفلاش';

  @override
  String get flashOnCallSubtitle => 'وميض فلاش الكاميرا أثناء رنين المكالمة';

  @override
  String get systemFlash => 'هاتفك يحتوي على إشعار فلاش خاص به';

  @override
  String get systemFlashSubtitle =>
      'أوقف أحدهما، وإلا سيومض الاثنان. ابحث في الإشعارات أو إمكانية الوصول';

  @override
  String get swipeUpToAnswer => 'اسحب للأعلى للرد';

  @override
  String get swipeDownToAnswer => 'اسحب للأسفل للرد';

  @override
  String get answerButtons => 'شاشة المكالمة';

  @override
  String get twoButtons => 'زران';

  @override
  String get oneButton => 'زر واحد';

  @override
  String get answerCall => 'الرد على المكالمة';

  @override
  String get callScreenEffects => 'تأثيرات شاشة المكالمة';

  @override
  String get callScreenEffectsSubtitle => 'زجاج وتوهّج على شاشة المكالمة';

  @override
  String get callScreenAnimations => 'حركات شاشة المكالمة';

  @override
  String get callScreenAnimationsSubtitle =>
      'حركة عند فتح شاشة المكالمة والرد عليها وتغيّرها';

  @override
  String get hideContactNumbers => 'إخفاء أرقام هواتف جهات الاتصال';

  @override
  String get hideContactNumbersSubtitle =>
      'تظهر جهات الاتصال المحفوظة بالاسم فقط، وكذلك في المكالمات';

  @override
  String get callButtonLabels => 'إظهار تسميات الأزرار';

  @override
  String get callButtonLabelsSubtitle => 'كلمات تحت أزرار شاشة المكالمة';

  @override
  String get callScreenDetails => 'إظهار تفاصيل المكالمة';

  @override
  String get callScreenDetailsSubtitle => 'الحالة والبلد وعلامتا HD وSIM';

  @override
  String get proximitySensor => 'مستشعر القرب';

  @override
  String get proximitySensorSubtitle =>
      'يطفئ الشاشة عندما يكون الهاتف على أذنك';

  @override
  String get callerPhoto => 'صورة المتصل';

  @override
  String get callerPhotoSubtitle =>
      'مكان ظهور صورة جهة الاتصال على شاشة المكالمة';

  @override
  String get callerPhotoSide => 'بجانب الاسم';

  @override
  String get callerPhotoStacked => 'فوق الاسم';

  @override
  String secondsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانية',
      many: '$count ثانية',
      few: '$count ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
    );
    return '$_temp0';
  }

  @override
  String get answerEndCalls => 'الرد على المكالمات وإنهاؤها';

  @override
  String get vibrateAnswerEnd => 'الاهتزاز عند الرد على المكالمة أو انتهائها';

  @override
  String get autoAnswer => 'الرد التلقائي مع سماعات الرأس';

  @override
  String get autoAnswerSubtitle => 'بلوتوث أو سلكية';

  @override
  String get autoAnswerDelay => 'تأخير الرد التلقائي';

  @override
  String get replyWithSms => 'الرد برسالة SMS';

  @override
  String get speakerDefault => 'المكالمات عبر مكبّر الصوت افتراضياً';

  @override
  String get speakerDefaultSubtitle => 'ليس عند توصيل سماعات الرأس أو البلوتوث';

  @override
  String get quickDeclineMessage => 'رسالة الرفض السريع';

  @override
  String get quickDeclineMessages => 'رسائل الرفض السريع';

  @override
  String get quickDeclineHint => 'تُرسل عند رفض مكالمة برسالة';

  @override
  String get addMessage => 'إضافة رسالة';

  @override
  String get settingNotAvailable => 'هذا الهاتف لا يحتوي على هذا الإعداد';

  @override
  String get notDefaultApp => 'ليس تطبيق الهاتف الافتراضي';

  @override
  String get notDefaultAppSubtitle => 'المكالمات الواردة تستخدم تطبيقاً آخر';

  @override
  String get notificationsOff => 'الإشعارات متوقفة';

  @override
  String get notificationsOffSubtitle => 'لن ترى المكالمات الواردة أو الفائتة';

  @override
  String get fullScreenOff => 'المكالمات بملء الشاشة متوقفة';

  @override
  String get fullScreenOffSubtitle => 'المكالمات الواردة تظهر كإشعار فقط';

  @override
  String get ringPopupOff => 'النوافذ المنبثقة للمكالمات متوقفة';

  @override
  String get ringPopupOffSubtitle =>
      'لا يمكن للمكالمات الواردة الظهور على الشاشة';

  @override
  String get xiaomiPopupsOff => 'شاشة المكالمة محظورة';

  @override
  String get xiaomiPopupsOffSubtitle =>
      'اسمح بشاشة القفل والنوافذ المنبثقة في الأذونات الأخرى';

  @override
  String get blockingPausedShort => 'تطبيق آخر يفحص مكالماتك';

  @override
  String get bluetoothNamesHidden => 'أسماء البلوتوث مخفية';

  @override
  String get bluetoothNamesHiddenSubtitle =>
      'لا يمكن للمكالمات التمييز بين ساعتك وسماعاتك';

  @override
  String get fix => 'إصلاح';

  @override
  String get callSettings => 'إعدادات المكالمات';

  @override
  String get needsAttention => 'يحتاج إلى انتباه';

  @override
  String get callerIdentification => 'تعريف المتصل';

  @override
  String get callerIdSpamApp => 'تطبيق معرّف المتصل والرسائل المزعجة';

  @override
  String get carrierSettings => 'إعدادات المشغّل';

  @override
  String get softwareUpdate => 'تحديث البرنامج';

  @override
  String get supportOneDialer => 'ادعم One Dialer';

  @override
  String get leaveATip => 'ترك بقشيش';

  @override
  String get tipSmall => 'بقشيش صغير';

  @override
  String get tipMedium => 'بقشيش متوسط';

  @override
  String get tipLarge => 'بقشيش كبير';

  @override
  String get tipsLoading => 'جارٍ التحميل…';

  @override
  String get tipsUnavailable =>
      'البقشيش غير متاح الآن. يلزم Google Play لتركه.';

  @override
  String get tipThanks => 'شكراً لدعمك One Dialer!';

  @override
  String get tipPending => 'بقشيشك قيد المعالجة. سيكتمل بعد اعتماد الدفع.';

  @override
  String get tipFailed => 'لم يكتمل البقشيش. لم يتم خصم أي مبلغ منك.';

  @override
  String get supportIntro =>
      'One Dialer مجاني، بلا إعلانات ولا تتبّع، وسيبقى كذلك. إذا كان مفيداً لك وتودّ المساعدة في استمراره، يمكنك ترك بقشيش لمرة واحدة. البقشيش لا يفتح أي ميزات.';

  @override
  String get supportThanksTitle => 'شكراً لدعمك';

  @override
  String get rateOnPlay => 'التقييم على Google Play';

  @override
  String get shareApp => 'مشاركة One Dialer';

  @override
  String shareAppText(String url) {
    return 'جرّب One Dialer، تطبيق هاتف مجاني بلا إعلانات: $url';
  }

  @override
  String get helpFeedback => 'المساعدة والملاحظات';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get aboutOneDialer => 'حول One Dialer';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get openDetails => 'فتح التفاصيل';

  @override
  String get writeInKeypad => 'الكتابة في لوحة الأرقام';

  @override
  String get tapRecentCall => 'الضغط على مكالمة أخيرة';

  @override
  String get chooseSimForCalls => 'أي شريحة تُستخدم للاتصال';

  @override
  String get appearance => 'المظهر';

  @override
  String get lagSuggestMessage =>
      'يعمل One Dialer ببطء على هذا الهاتف. التأثيرات الأقل تبقيه سلساً. يمكنك تغيير ذلك من الإعدادات › العرض والتأثيرات.';

  @override
  String get reduce => 'تقليل';

  @override
  String get reduceVisualEffects => 'تقليل التأثيرات البصرية';

  @override
  String get displaySize => 'حجم العرض';

  @override
  String get displaySizeSmall => 'صغير';

  @override
  String get displaySizeDefault => 'افتراضي';

  @override
  String get displaySizeLarge => 'كبير';

  @override
  String get displaySizeLarger => 'أكبر';

  @override
  String get displaySizeApp => 'حجم التطبيق';

  @override
  String get displaySizeNavBar => 'حجم شريط التنقل';

  @override
  String get reduceVisualEffectsSubtitle =>
      'تقليل التمويه يجعل الأداء أسلس على الهواتف الأبطأ';

  @override
  String get callScreenEdgeGlow => 'توهّج حواف شاشة المكالمة';

  @override
  String get darkModeEdgeGlow => 'قوة التوهّج';

  @override
  String get edgeGlowClassic => 'كلاسيكي';

  @override
  String get edgeGlowSoft => 'ناعم';

  @override
  String get edgeGlowBold => 'قوي';

  @override
  String get glassStyle => 'نمط الزجاج';

  @override
  String get navBarFrosted => 'توهّج الحواف';

  @override
  String get navBarLiquid => 'الزجاج السائل';

  @override
  String get navBarGlass => 'تأثير الزجاج';

  @override
  String get navGlassPremium => 'انكسار كامل';

  @override
  String get navGlassStandard => 'خفيف';

  @override
  String get navGlassAuto => 'تلقائي';

  @override
  String get glassSettings => 'الزجاج والتمويه';

  @override
  String get splashIcon => 'أيقونة التطبيق على شاشة التشغيل';

  @override
  String get splashIconSubtitle => 'عند الإيقاف: شاشة فارغة أثناء فتح التطبيق';

  @override
  String get liquidGlassOn => 'الزجاج السائل مفعّل';

  @override
  String get liquidScopeAll => 'كل شيء';

  @override
  String get liquidScopeControls => 'شريط التنقل والأزرار';

  @override
  String get liquidScopeNavbar => 'شريط التنقل فقط';

  @override
  String get glassExperimentalNote =>
      'الزجاج السائل تجريبي وهو الأثقل بين الأنماط: يحتاج إلى قوة رسوميات أكبر حتى من توهّج الحواف، وهو مُجهد أصلاً. إذا تقطّع التمرير، جرّب شريط التنقل فقط أو تأثير الزجاج › تلقائي، أو ارجع إلى توهّج الحواف. على الهواتف الأبطأ، العرض والتأثيرات › تقليل التأثيرات البصرية هو الأسلس.';

  @override
  String get callsFromOtherApps => 'مكالمات التطبيقات الأخرى';

  @override
  String get callsFromOtherAppsSubtitle =>
      'إظهار مكالمات واتساب وغيره من التطبيقات في الأخيرة';

  @override
  String get manageContactsSubtitle =>
      'العرض، موقع الحفظ، الاستيراد والتصدير، الشريحة، المكررات';

  @override
  String get googleContactsSync => 'مزامنة جهات اتصال Google';

  @override
  String get googleContactsSyncSubtitle =>
      'الحسابات التي تتم مزامنتها، والنسخ الاحتياطي لجهات اتصال الهاتف';

  @override
  String get defaultApps => 'التطبيقات الافتراضية';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get setupTitle => 'عيّن One Dialer كتطبيق الهاتف الافتراضي';

  @override
  String get setupBody =>
      'مطلوب لإجراء المكالمات والرد عليها، وعرض سجل المكالمات وجهات الاتصال، وحظر الأرقام.';

  @override
  String get settingUp => 'جارٍ الإعداد…';

  @override
  String get setupDisclosure =>
      'يستخدم One Dialer صلاحية الهاتف لإجراء المكالمات وإدارتها على شرائحك، وسجل المكالمات لعرض الأخيرة والفائتة، وجهات الاتصال للأسماء والصور والبحث، والإشعارات للمكالمات الواردة والجارية والفائتة. مكالماتك وسجلها وجهات اتصالك لا تغادر هاتفك أبداً. تقارير الأعطال (بلا بيانات شخصية) تساعد في إصلاح الأخطاء.';

  @override
  String get installedDirectly => 'تم التثبيت مباشرة';

  @override
  String get anotherAppStore => 'متجر تطبيقات آخر';

  @override
  String aboutApp(String app) {
    return 'حول $app';
  }

  @override
  String get updateAvailable => 'يتوفر تحديث';

  @override
  String get versionUpToDate => 'الإصدار محدّث';

  @override
  String get checkForUpdates => 'التحقق من التحديثات';

  @override
  String get checking => 'جارٍ التحقق…';

  @override
  String get version => 'الإصدار';

  @override
  String get build => 'رقم البناء';

  @override
  String get installedFrom => 'تم التثبيت من';

  @override
  String get device => 'الجهاز';

  @override
  String get androidVersion => 'إصدار أندرويد';

  @override
  String get openSourceLicences => 'تراخيص المصدر المفتوح';

  @override
  String get copyrightNotice =>
      'Copyright (C) 2026 Syed Arham Raza\nبرنامج حر بموجب رخصة GNU العامة الإصدار 3.0، دون أي ضمان';

  @override
  String get changelog => 'سجل التغييرات';

  @override
  String installedOn(String date) {
    return 'تم التثبيت $date';
  }

  @override
  String get earlierVersions => 'الإصدارات السابقة';

  @override
  String get aboutThisUpdate => 'حول هذا التحديث';

  @override
  String get reportLag => 'الإبلاغ عن بطء';

  @override
  String get reportLagMessage =>
      'أرسل توقيتات الأداء الأخيرة وأسماء الشاشات والإجراءات وتفاصيل الجهاز للمساعدة في اكتشاف أسباب البطء. لا تتضمن أرقام الهواتف ولا جهات الاتصال ولا الرسائل.';

  @override
  String get sendReport => 'إرسال التقرير';

  @override
  String get reportUnavailable =>
      'الإبلاغ غير متاح أو طُلب مؤخراً. حاول مرة أخرى بعد دقيقة.';

  @override
  String get reportQueued => 'تمت إضافة التقرير إلى قائمة الانتظار';

  @override
  String reportQueuedMessage(String id) {
    return 'تم حفظ تقريرك ليُرفع عندما يتوفر الإبلاغ. شارك هذا المعرّف مع ملاحظاتك:\\n\\n$id';
  }

  @override
  String get copy => 'نسخ';

  @override
  String get paste => 'لصق';

  @override
  String get copyId => 'نسخ المعرّف';

  @override
  String get reportIdCopied => 'تم نسخ معرّف التقرير';

  @override
  String get editSpeedDial => 'تعديل الاتصال السريع';

  @override
  String get clearNumber => 'مسح الرقم';

  @override
  String get changeNumber => 'تغيير الرقم';

  @override
  String get numberCopied => 'تم نسخ الرقم';

  @override
  String get noEmailApp => 'لم يتم العثور على تطبيق بريد إلكتروني';

  @override
  String get noBrowser => 'لم يتم العثور على متصفح';

  @override
  String get sendFeedback => 'إرسال ملاحظات';

  @override
  String get feedbackTypeTitle => 'ما موضوع ملاحظتك؟';

  @override
  String get feedbackBug => 'الإبلاغ عن مشكلة';

  @override
  String get feedbackIdea => 'اقتراح فكرة';

  @override
  String get feedbackQuestion => 'طرح سؤال';

  @override
  String get feedbackBugBody =>
      'ماذا حدث؟\n\n\nما الذي توقعت حدوثه؟\n\n\nخطوات تكرار المشكلة:\n\n\nهل تحدث في كل مرة؟\n\n\nتسجيل الشاشة أو لقطة شاشة يساعد كثيراً.';

  @override
  String get developer => 'المطوّر';

  @override
  String get joinDiscord => 'انضم إلى Discord الخاص بـ One Dialer';

  @override
  String get joinDiscordSubtitle =>
      'المساعدة، الإبلاغ عن الأخطاء، الأفكار والأخبار';

  @override
  String get downloadStopped =>
      'توقف التنزيل. حاول مرة أخرى عند الاتصال بالإنترنت.';

  @override
  String get couldNotInstallUpdate => 'تعذّر تثبيت التحديث. حاول مرة أخرى.';

  @override
  String get updateCancelled =>
      'تم إلغاء التحديث. يمكنك تنزيله في أي وقت من هنا.';

  @override
  String get noInternet => 'لا يوجد اتصال بالإنترنت. اتصل وحاول مرة أخرى.';

  @override
  String get couldNotDownloadUpdate => 'تعذّر تنزيل التحديث. حاول مرة أخرى.';

  @override
  String get softwareInformation => 'معلومات البرنامج';

  @override
  String get autoDownload => 'التنزيل التلقائي';

  @override
  String get downloadAndInstall => 'تنزيل وتثبيت';

  @override
  String get installAndRestart => 'تثبيت وإعادة التشغيل';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get downloading => 'جارٍ التنزيل…';

  @override
  String get noNetwork => 'لا يوجد اتصال بالشبكة';

  @override
  String get notFromPlay =>
      'التحديثات تأتي من Google Play. هذه النسخة لم تُثبَّت من Play.';

  @override
  String get notFromPlayTitle => 'ليست من Google Play';

  @override
  String get notFromPlayWarning =>
      'هذه النسخة لم تُثبَّت من Google Play، لذا لن تتلقى تحديثات وربما تم تعديلها. يمكنك الاستمرار في استخدامها، أو الحصول على النسخة الرسمية من النسخة التجريبية.';

  @override
  String get keepUsing => 'متابعة الاستخدام';

  @override
  String get getOfficialVersion => 'الحصول على النسخة الرسمية';

  @override
  String get couldNotReachPlay => 'تعذّر الوصول إلى Google Play';

  @override
  String get softwareVersion => 'إصدار البرنامج';

  @override
  String get closedBeta => 'تجريبي مغلق';

  @override
  String get newVersionAvailable => 'يتوفر إصدار جديد';

  @override
  String get autoDownloadExplainer =>
      'عندما يتحقق One Dialer من تحديثات Google Play عند فتحه. لا تُثبَّت التحديثات إلا عند الضغط على تنزيل وتثبيت.';

  @override
  String get autoUpdateNeverSubtitle => 'فقط عند الضغط على التحقق من التحديثات';

  @override
  String get autoUpdateAlwaysSubtitle => 'التحقق يستهلك بيانات قليلة جداً';

  @override
  String get autoUpdateNever => 'أبداً';

  @override
  String get autoUpdateWifiOnly => 'عبر Wi-Fi فقط';

  @override
  String get autoUpdateAlways => 'عبر Wi-Fi أو بيانات الجوال';

  @override
  String get displayAndEffects => 'العرض والتأثيرات';

  @override
  String get keypadAndRecents => 'لوحة الأرقام والأخيرة';

  @override
  String get logIncoming => 'واردة';

  @override
  String get logOutgoing => 'صادرة';

  @override
  String get logMissed => 'فائتة';

  @override
  String get logRejected => 'مرفوضة';

  @override
  String get logBlocked => 'محظورة';

  @override
  String logRangFor(String type, String duration) {
    return '$type (رنّت لمدة $duration)';
  }

  @override
  String get record => 'تسجيل';

  @override
  String get stopRecording => 'إيقاف التسجيل';

  @override
  String get recordSetUpFirst => 'تسجيل (يلزم الإعداد في الإعدادات)';

  @override
  String get recordingNow => 'جارٍ التسجيل';

  @override
  String get callRecording => 'تسجيل المكالمات';

  @override
  String get recorderApp => 'One Recorder';

  @override
  String get recorderBothSides => 'يسجّل الطرفين في مكالماتك';

  @override
  String get recorderNeedsSetup => 'أعدّ تسجيل الطرفين في One Recorder';

  @override
  String get recorderHelperStopped =>
      'تسجيل الطرفين متوقف: شغّل المساعد في One Recorder';

  @override
  String get recorderUntrusted =>
      'المسجّل يعمل فقط مع One Dialer من Google Play. ثبّته من Play، أو حدّث التطبيقين.';

  @override
  String get recordingConsentTitle => 'قبل أن تسجّل';

  @override
  String get recordingConsentBody =>
      'تختلف قوانين التسجيل من بلد لآخر، وبعضها يشترط موافقة جميع أطراف المكالمة. أنت مسؤول عن إخبار الطرف الآخر والحصول على موافقته. تبقى التسجيلات على هذا الهاتف ولا تُرفع أبداً.';

  @override
  String get recordingConsentAccept => 'أفهم ذلك';

  @override
  String get recordings => 'التسجيلات';

  @override
  String get noRecordings => 'لا توجد تسجيلات بعد';

  @override
  String get noRecordingsSubtitle =>
      'اضغط ⋮ › تسجيل على شاشة المكالمة أثناء المكالمة';

  @override
  String get deleteAllRecordings => 'حذف كل التسجيلات';

  @override
  String get deleteAllRecordingsTitle => 'حذف كل التسجيلات؟';

  @override
  String get deleteAllRecordingsMessage => 'لا يمكن استعادتها.';

  @override
  String get recordingNotSetUp => 'المكالمات لا تُسجَّل';

  @override
  String get recordingNotSetUpSubtitle =>
      'التسجيل التلقائي مفعّل، لكن One Recorder لم يتم إعداده';

  @override
  String get rename => 'إعادة تسمية';

  @override
  String get star => 'تمييز بنجمة';

  @override
  String get unstar => 'إزالة النجمة';

  @override
  String get filterStarred => 'المميزة';

  @override
  String get filterUnknown => 'المجهولة';

  @override
  String get saveToPhone => 'حفظ في الهاتف';

  @override
  String get searchRecordings => 'البحث في التسجيلات';

  @override
  String get renameRecording => 'إعادة تسمية التسجيل';

  @override
  String recordingsSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حفظ $count تسجيل في Recordings/One Dialer',
      many: 'تم حفظ $count تسجيلاً في Recordings/One Dialer',
      few: 'تم حفظ $count تسجيلات في Recordings/One Dialer',
      two: 'تم حفظ تسجيلين في Recordings/One Dialer',
      one: 'تم الحفظ في Recordings/One Dialer',
    );
    return '$_temp0';
  }

  @override
  String get recordingSaveFailed => 'تعذّر الحفظ في الهاتف';

  @override
  String deleteRecordings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count تسجيل؟',
      many: 'حذف $count تسجيلاً؟',
      few: 'حذف $count تسجيلات؟',
      two: 'حذف هذين التسجيلين؟',
      one: 'حذف هذا التسجيل؟',
    );
    return '$_temp0';
  }

  @override
  String get noMatchingRecordings => 'لا توجد تسجيلات مطابقة';

  @override
  String get addContact => 'إضافة جهة اتصال';

  @override
  String get autoRecord => 'التسجيل التلقائي';

  @override
  String get autoRecordOff => 'متوقف';

  @override
  String get autoRecordAll => 'كل المكالمات';

  @override
  String get autoRecordUnknown => 'الأرقام المجهولة';

  @override
  String get autoRecordContacts => 'جهات اتصال محددة';

  @override
  String get recordTheseContacts => 'جهات الاتصال المراد تسجيلها';

  @override
  String get neverRecord => 'عدم التسجيل أبداً';

  @override
  String get neverRecordSubtitle =>
      'جهات اتصال يتجاوزها التسجيل التلقائي دائماً';

  @override
  String get storageUsed => 'المساحة المستخدمة';

  @override
  String get autoDelete => 'الحذف التلقائي';

  @override
  String get autoDeleteSubtitle => 'التسجيلات المميزة بنجمة تُحفظ دائماً';

  @override
  String get autoDeleteNever => 'أبداً';

  @override
  String autoDeleteDays(int days) {
    return 'بعد $days يوماً';
  }

  @override
  String get imeiTitle => 'IMEI';

  @override
  String get imeiUnavailable =>
      'أندرويد لا يسمح للتطبيقات بعرض IMEI. يمكنك إيجاده في إعدادات هاتفك ضمن حول الهاتف.';

  @override
  String get aboutPhone => 'حول الهاتف';

  @override
  String get glassStyleSubtitle =>
      'الزجاج السائل ينحني ما خلفه لكنه يستهلك طاقة أكبر';

  @override
  String get darkModeEdgeGlowSubtitle =>
      'مدى سطوع توهّج الحواف الزجاجية في الوضع الداكن';

  @override
  String get liquidGlassOnSubtitle => 'أجزاء التطبيق التي تستخدم الزجاج السائل';

  @override
  String get navBarGlassSubtitle => 'الانكسار الكامل هو الأجمل؛ الخفيف أسلس';

  @override
  String get tapRecentCallSubtitle =>
      'ما يحدث عند الضغط على مكالمة في المكالمات';

  @override
  String get callScreenEdgeGlowSubtitle =>
      'مدى سطوع توهّج حواف أزرار المكالمة الزجاجية';

  @override
  String get answerButtonsSubtitle =>
      'نمط الرد، التأثيرات، تسميات الأزرار، الصورة، الخلفية';

  @override
  String get incomingCallsSubtitle => 'شريط أو ملء الشاشة، نطق المتصل، الفلاش';

  @override
  String get answerEndCallsSubtitle =>
      'الاهتزاز، الرد التلقائي، الرد برسائل SMS، مكبّر الصوت';

  @override
  String get sectionCalls => 'المكالمات';

  @override
  String get sectionMakingCalls => 'إجراء المكالمات';

  @override
  String get sectionBlocking => 'الخصوصية والحظر';

  @override
  String get sectionDisplay => 'العرض';

  @override
  String get sectionSystem => 'جهات الاتصال والنظام';

  @override
  String get androidSettings => 'إعدادات أندرويد';

  @override
  String get callRecordingSubtitle =>
      'التسجيل التلقائي، التسجيلات، الحذف التلقائي';

  @override
  String get blockAndFilterSubtitle => 'قائمة الحظر، الأرقام المجهولة والخاصة';

  @override
  String get contactsSettingsSubtitle => 'جهات الاتصال المعروضة، مزامنة Google';

  @override
  String get androidSettingsSubtitle =>
      'الإشعارات، التطبيقات الافتراضية، المشغّل';

  @override
  String get searchSettings => 'البحث في الإعدادات';

  @override
  String get carrierSettingsSubtitle =>
      'تحويل المكالمات، انتظار المكالمات ومعرّف المتصل';

  @override
  String get callBackground => 'خلفية المكالمة';

  @override
  String get callBackgroundAllSubtitle =>
      'لكل مكالمة، ما لم تكن لجهة الاتصال خلفية خاصة بها';

  @override
  String get callBackgroundDefault => 'افتراضي';

  @override
  String get callBackgroundColour => 'لون';

  @override
  String get callBackgroundPhoto => 'صورة';

  @override
  String get callBackgroundAurora => 'الشفق';

  @override
  String get callBackgroundAuto => 'تلقائي';

  @override
  String get callBackgroundAutoNote =>
      'تلقائي: يحصل كل متصل على ألوانه الخاصة، من صورة جهة الاتصال أو من اسمه.';

  @override
  String get callBackgroundColourNote => 'كل مكالمة تستخدم هذا اللون.';

  @override
  String get callBackgroundChangePhoto => 'تغيير الصورة';

  @override
  String get callBackgroundPhotoBackupNote =>
      'تُحفظ الصور على هذا الهاتف فقط. للاحتفاظ بها بعد إعادة تثبيت One Dialer أو على هاتف جديد،';

  @override
  String get callBackgroundPhotoBackupLink => 'انسخ إعداداتك احتياطياً';

  @override
  String get callBackgroundSoft => 'تمويه وتعتيم';

  @override
  String get callBackgroundSoftSubtitle => 'يُنعّم الصورة خلف المكالمة';

  @override
  String get callBackgroundContactPhoto => 'صورة جهة الاتصال';

  @override
  String get callBackgroundContactPhotoSubtitle =>
      'أندرويد يحتفظ بصور جهات الاتصال بحجم صغير؛ اختر صورة للحصول على صورة أوضح';

  @override
  String get callBackgroundSameAsAll => 'نفس خلفية كل المكالمات';

  @override
  String get callBackgroundAllNote =>
      'جهة الاتصال التي لها خلفية مكالمة خاصة، محددة في صفحتها، تستخدمها بدلاً من ذلك.';

  @override
  String get callBackgroundContactNote =>
      'تُستخدم لجهة الاتصال هذه بدلاً من خلفية المكالمة العامة لكل المكالمات.';

  @override
  String get backUpRestore => 'النسخ الاحتياطي والاستعادة';

  @override
  String get backUpRestoreSubtitle =>
      'الإعدادات وملاحظات المكالمات والخلفيات في ملف واحد';

  @override
  String get backUpNow => 'نسخ احتياطي الآن';

  @override
  String lastBackup(String time) {
    return 'آخر نسخة احتياطية: $time';
  }

  @override
  String get backupNever => 'لم يتم النسخ الاحتياطي بعد';

  @override
  String get restoreBackup => 'استعادة';

  @override
  String get restoreBackupSubtitle => 'اختر ملف نسخة احتياطية';

  @override
  String get autoBackup => 'النسخ الاحتياطي التلقائي';

  @override
  String get backupFrequency => 'التكرار';

  @override
  String get backupEveryDay => 'كل يوم';

  @override
  String get backupEvery3Days => 'كل 3 أيام';

  @override
  String get backupEveryWeek => 'كل أسبوع';

  @override
  String get backupEveryMonth => 'كل شهر';

  @override
  String get backupLocation => 'الموقع';

  @override
  String get backupLocationNone => 'اختر مجلداً؛ المستندات مكان مناسب';

  @override
  String get backupFailed =>
      'فشلت آخر نسخة احتياطية. اضغط على الموقع لاختيار المجلد مرة أخرى.';

  @override
  String get backupFootnote =>
      'إعداداتك والاتصال السريع وملاحظات المكالمات وخلفيات المكالمات مع صورها، في ملف واحد تستبدله كل نسخة احتياطية. يعمل النسخ الاحتياطي التلقائي عند فتح One Dialer أو انتهاء مكالمة.';

  @override
  String get backedUp => 'تم النسخ الاحتياطي';

  @override
  String get couldNotBackUp => 'تعذّر النسخ الاحتياطي إلى ذلك المجلد';

  @override
  String get importSettingsTitle => 'استبدال إعداداتك؟';

  @override
  String get importSettingsMessage =>
      'سيتم استبدال إعداداتك والاتصال السريع وملاحظات المكالمات وخلفياتها بما في الملف. ثم يُعاد تشغيل One Dialer.';

  @override
  String get importSettingsInCall => 'لا يمكن استيراد الإعدادات أثناء مكالمة';

  @override
  String get notASettingsFile => 'هذا ليس ملف إعدادات One Dialer';

  @override
  String endHeldCall(String name) {
    return 'إنهاء المكالمة مع $name';
  }

  @override
  String get fullScreenAsk =>
      'المكالمات الواردة تظهر فقط في شريط الإشعارات. في الصفحة التالية، فعّل إشعارات ملء الشاشة لـ One Dialer. إذا كانت تبدو مفعّلة أصلاً، أوقفها ثم فعّلها مجدداً.';

  @override
  String get xiaomiPopupsAsk =>
      'لا يمكن للمكالمات الواردة فتح شاشة المكالمة. في الصفحة التالية، ضمن الأذونات الأخرى، اسمح بـ «العرض على شاشة القفل» و«عرض النوافذ المنبثقة أثناء التشغيل في الخلفية».';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get vipCalls => 'مكالمات VIP';

  @override
  String get vipCallsSubtitle => 'ترنّ حتى في الوضع الصامت أو الاهتزاز';

  @override
  String get vipRing => 'الرنين في الوضع الصامت لجهات VIP';

  @override
  String get vipRingSubtitle =>
      'الرنين حتى في الوضع الصامت أو الاهتزاز، ثم العودة';

  @override
  String get vipFavourites => 'تضمين المفضلة';

  @override
  String get vipFavouritesSubtitle => 'جهات اتصالك المميزة بنجمة تُعد من VIP';

  @override
  String get vipContacts => 'جهات اتصال VIP';

  @override
  String get vipNeedsAccess => 'لا يمكن لمكالمات VIP الرنين في الوضع الصامت';

  @override
  String get vipNeedsAccessSubtitle =>
      'اسمح بفحص المكالمات والوصول إلى عدم الإزعاج';

  @override
  String get vipDndHint =>
      'عند تفعيل عدم الإزعاج، اسمح لجهات الاتصال المميزة بنجمة في إعداداته.';

  @override
  String get rowCallButton => 'زر الاتصال في الصفوف';

  @override
  String get rowCallButtonSubtitle => 'زر اتصال في كل صف في المكالمات';

  @override
  String get swipeToCall => 'السحب للاتصال أو المراسلة';

  @override
  String get swipeToCallSubtitle =>
      'اسحب الصف لليمين للاتصال، ولليسار للمراسلة';

  @override
  String get clearDefault => 'مسح الافتراضي';

  @override
  String get swipeStyle => 'نمط السحب';

  @override
  String get swipeStylePill => 'زر زجاجي';

  @override
  String get swipeStyleFlat => 'مسطّح';

  @override
  String get quickCalling => 'الاتصال السريع';

  @override
  String get quickCallingSubtitle => 'ما يفعله الضغط أو السحب على مكالمة';

  @override
  String get useRecentSim => 'استخدام الشريحة الأخيرة';

  @override
  String get simSameAsPhone => 'نفس الهاتف';

  @override
  String alwaysSim(Object sim) {
    return 'دائماً $sim';
  }

  @override
  String get keypadSimButtons => 'زرّا اتصال';

  @override
  String get keypadSimButtonsSubtitle =>
      'واحد لكل شريحة، بدلاً من زر اتصال واحد';

  @override
  String get keypadSimButtonsOneSim => 'على الهواتف ذات الشريحتين فقط';

  @override
  String get simpleKeypad => 'لوحة أرقام بسيطة';

  @override
  String get keypadStyleButtons => 'أزرار';

  @override
  String get keypadStyleSimple => 'بسيطة';

  @override
  String get keypadSettings => 'لوحة الأرقام';

  @override
  String get keypadSettingsSubtitle =>
      'زرّا اتصال، لوحة أرقام بسيطة، الاتصال السريع';

  @override
  String get phoneDefaultSim => 'الشريحة الافتراضية للهاتف';

  @override
  String get simRulesHint =>
      'شريحة جهة الاتصال الخاصة بها، المحددة في صفحتها، لها الأولوية دائماً.';

  @override
  String get callButtonStyle => 'نمط زر الاتصال';

  @override
  String get callButtonTint => 'تظليل ناعم';

  @override
  String get callButtonGlyph => 'رمز فقط';

  @override
  String get callButtonLit => 'دائرة خضراء';

  @override
  String get tapAlreadyCalls => 'الضغط على مكالمة يتصل بها بالفعل';

  @override
  String get simCards => 'شرائح SIM';

  @override
  String get groupByContact => 'التجميع حسب جهة الاتصال';

  @override
  String get dontGroupByContact => 'عدم التجميع حسب جهة الاتصال';

  @override
  String get keypadAndContacts => 'لوحة الأرقام وجهات الاتصال';

  @override
  String get swipeToCallSim => 'السحب للاتصال';

  @override
  String get sameAsKeypad => 'نفس لوحة الأرقام وجهات الاتصال';

  @override
  String get tapSimUnused =>
      'يُستخدم فقط عندما يكون الضغط على مكالمة أخيرة مضبوطاً على اتصال، في الاتصال السريع';

  @override
  String get swipeSimUnused =>
      'يُستخدم فقط عندما يكون السحب للاتصال مفعّلاً، في الاتصال السريع';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingStart => 'ابدأ';

  @override
  String get onboardingLookTitle => 'اجعله لك';

  @override
  String get onboardingLookBody =>
      'اختر لغة التطبيق وما إذا كان فاتحاً أم داكناً.';

  @override
  String get onboardingAnswerTitle => 'الرد على المكالمات';

  @override
  String get onboardingAnswerBody =>
      'اختر شكل المكالمات الواردة وطريقة الرد عليها.';

  @override
  String get onboardingHealthTitle => 'جاهز للمكالمات';

  @override
  String get onboardingHealthBody =>
      'المكالمات الواردة تحتاج هذه الأذونات من أندرويد. اضغط على أي منها لإصلاحه.';

  @override
  String get onboardingAllSet => 'كل شيء جاهز';

  @override
  String get onboardingCallingTitle => 'إجراء المكالمات';

  @override
  String get onboardingCallingBody =>
      'اختر الشريحة المستخدمة للمكالمات وما يفعله الضغط أو السحب على مكالمة.';

  @override
  String get mergeDuplicatedNames => 'دمج الأسماء المكررة';

  @override
  String get mergeDuplicatedNumbers => 'دمج الأرقام المكررة';

  @override
  String get manuallyMergeDuplicates => 'دمج المكررات يدوياً';

  @override
  String get sameNumberContacts => 'جهات اتصال بنفس الرقم';

  @override
  String get sameNameContacts => 'جهات اتصال بنفس الاسم';

  @override
  String groupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعة',
      many: '$count مجموعة',
      few: '$count مجموعات',
      two: 'مجموعتان',
      one: 'مجموعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get mergeManually => 'دمج يدوي';

  @override
  String get manualMergingDetails => 'تفاصيل الدمج اليدوي';

  @override
  String get nameRequired => 'الاسم (مطلوب)';

  @override
  String get numbersSelectMany => 'الرقم (يمكن تحديد أكثر من رقم)';

  @override
  String mergeDeletesNumbers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيتم حذف الأرقام غير المحددة وعددها $count من جهة الاتصال.',
      many: 'سيتم حذف الأرقام غير المحددة وعددها $count من جهة الاتصال.',
      few: 'سيتم حذف الأرقام غير المحددة وعددها $count من جهة الاتصال.',
      two: 'سيتم حذف الرقمين غير المحددين من جهة الاتصال.',
      one: 'سيتم حذف الرقم غير المحدد من جهة الاتصال.',
    );
    return '$_temp0';
  }

  @override
  String get blockCalls => 'حظر المكالمات';

  @override
  String get blocklist => 'قائمة الحظر';

  @override
  String get blocklistSubtitle => 'أرقام محظورة دائماً';

  @override
  String get allowlist => 'قائمة السماح';

  @override
  String get allowlistSubtitle => 'أرقام لا تُحظر أبداً';

  @override
  String get none => 'لا شيء';

  @override
  String get noNumbers => 'لا توجد أرقام';

  @override
  String get blockByPrefix => 'الحظر حسب البادئة';

  @override
  String get numberPrefix => 'بادئة الرقم، مثل 0300';

  @override
  String startsWith(String prefix) {
    return 'يبدأ بـ $prefix';
  }

  @override
  String removeFromBlocklist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إزالة $count رقم من قائمة الحظر؟',
      many: 'إزالة $count رقماً من قائمة الحظر؟',
      few: 'إزالة $count أرقام من قائمة الحظر؟',
      two: 'إزالة رقمين من قائمة الحظر؟',
      one: 'إزالة رقم واحد من قائمة الحظر؟',
    );
    return '$_temp0';
  }

  @override
  String removeFromAllowlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إزالة $count رقم من قائمة السماح؟',
      many: 'إزالة $count رقماً من قائمة السماح؟',
      few: 'إزالة $count أرقام من قائمة السماح؟',
      two: 'إزالة رقمين من قائمة السماح؟',
      one: 'إزالة رقم واحد من قائمة السماح؟',
    );
    return '$_temp0';
  }

  @override
  String searchContactNumbers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'البحث ضمن $count رقم جهة اتصال',
      many: 'البحث ضمن $count رقم جهة اتصال',
      few: 'البحث ضمن $count أرقام جهات اتصال',
      two: 'البحث ضمن رقمي جهتي اتصال',
      one: 'البحث ضمن رقم جهة اتصال واحد',
    );
    return '$_temp0';
  }

  @override
  String get unofficialBuildTitle => 'نسخة غير رسمية';

  @override
  String get unofficialBuildCredit =>
      'مبني على One Dialer من Syed Arham Raza، github.com/syedarhamraza/one-dialer';

  @override
  String get unofficialBuildNotice =>
      'نسخة غير رسمية. مبنية على One Dialer من Syed Arham Raza، github.com/syedarhamraza/one-dialer';

  @override
  String mergeAll(String count) {
    return 'دمج الكل ($count)';
  }

  @override
  String mergeGroupsTitle(String count, String groups) {
    return 'دمج $count من جهات الاتصال في $groups؟';
  }

  @override
  String get mergeGroupsMessage =>
      'تصبح كل مجموعة جهة اتصال واحدة، بكل أرقامها وتفاصيلها.';

  @override
  String get privacySecurity => 'الخصوصية والأمان';

  @override
  String get privacySecuritySubtitle => 'قفل التطبيق، الخزنة الخاصة';

  @override
  String get appLock => 'قفل التطبيق';

  @override
  String get appLockSubtitle =>
      'طلب البصمة أو الوجه أو قفل الشاشة لفتح One Dialer';

  @override
  String get appLockNeedsScreenLock =>
      'عيّن قفلاً للشاشة في إعدادات هاتفك أولاً';

  @override
  String get appLockCalls =>
      'تظل المكالمات ترنّ ويمكن الرد عليها والتطبيق مقفل.';

  @override
  String get lockAfter => 'القفل';

  @override
  String get lockImmediately => 'فوراً';

  @override
  String get lockAfterOneMinute => 'بعد دقيقة واحدة';

  @override
  String get lockAfterFiveMinutes => 'بعد 5 دقائق';

  @override
  String get appLocked => 'One Dialer مقفل';

  @override
  String get unlock => 'فتح القفل';

  @override
  String get unlockOneDialer => 'فتح قفل One Dialer';

  @override
  String get privateVault => 'الخزنة الخاصة';

  @override
  String get privateVaultSubtitle =>
      'جهات اتصال ومكالمات لا يراها إلا One Dialer';

  @override
  String get unlockPrivateVault => 'فتح قفل الخزنة الخاصة';

  @override
  String get moveToVault => 'نقل إلى الخزنة الخاصة';

  @override
  String moveToVaultTitle(String name) {
    return 'نقل $name إلى الخزنة الخاصة؟';
  }

  @override
  String get moveToVaultMessage =>
      'تخرج جهة الاتصال وسجل مكالماتها من جهات اتصال هاتفك وسجل المكالمات، فلا تراها التطبيقات الأخرى. تظل مكالماتها ترنّ وتُظهر اسمها.';

  @override
  String get move => 'نقل';

  @override
  String get movedToVault => 'تم النقل إلى الخزنة الخاصة';

  @override
  String get moveOutOfVault => 'إعادة إلى جهات الاتصال';

  @override
  String get movedOutOfVault => 'تمت الإعادة إلى جهات الاتصال';

  @override
  String get couldNotOpenVault => 'تعذّر تحديث الخزنة الخاصة';

  @override
  String get deleteFromVaultMessage =>
      'يحذف جهة الاتصال ومكالماتها من الخزنة نهائياً.';

  @override
  String get vaultEmpty =>
      'لا توجد جهات اتصال خاصة بعد. افتح جهة اتصال واختر ⋮ › نقل إلى الخزنة الخاصة.';

  @override
  String get vaultCalls => 'سجل المكالمات';

  @override
  String get vaultImport => 'استيراد إلى الخزنة';

  @override
  String get vaultExportMessage =>
      'الملف المُصدَّر غير مشفّر: يمكن لأي شخص لديه الملف قراءة جهات الاتصال هذه.';

  @override
  String get vaultUninstallNote =>
      'تُحفظ الخزنة على هذا الهاتف فقط، مشفّرة، ولا تُنسخ احتياطياً أبداً. إلغاء تثبيت One Dialer أو مسح بياناته يحذفها، لذا صدّرها أولاً.';

  @override
  String get appLockedHint => 'استخدم البصمة أو الوجه أو قفل الشاشة لفتحه';
}
