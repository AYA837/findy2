// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Findy';

  @override
  String get language => 'اللغة';

  @override
  String get languageSaveError =>
      'تعذّر حفظ تفضيل اللغة. يُرجى المحاولة مرة أخرى.';

  @override
  String get themeSaveError =>
      'تعذّر حفظ تفضيل المظهر. يُرجى المحاولة مرة أخرى.';

  @override
  String get languageAndTheme => 'اللغة والمظهر';

  @override
  String get english => 'English';

  @override
  String get french => 'Français';

  @override
  String get arabic => 'العربية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get enterYourName => 'أدخل اسمك';

  @override
  String get pleaseEnterYourName => 'يُرجى إدخال اسمك';

  @override
  String get saveName => 'حفظ الاسم';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get theme => 'المظهر';

  @override
  String get dark => 'داكن';

  @override
  String get light => 'فاتح';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailHint => 'you@university.edu';

  @override
  String get password => 'كلمة المرور';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get forgotPasswordDescription =>
      'أدخل عنوان البريد الإلكتروني المرتبط بحسابك لإعادة تعيين كلمة المرور.';

  @override
  String get continueAsEnterprise => 'المتابعة كجهة مؤسسية';

  @override
  String get registerEnterprise => 'تسجيل جهة مؤسسية';

  @override
  String get enterpriseLogin => 'تسجيل دخول الجهة المؤسسية';

  @override
  String get enterpriseEmail => 'البريد الإلكتروني للجهة';

  @override
  String get enterpriseRegistration => 'تسجيل جهة مؤسسية';

  @override
  String get enterpriseName => 'اسم الشركة أو المؤسسة';

  @override
  String get contactPersonName => 'الاسم الكامل للشخص المسؤول عن التواصل';

  @override
  String get contactName => 'اسم جهة الاتصال';

  @override
  String get organisationName => 'اسم المؤسسة';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get newPassword => 'كلمة مرور جديدة';

  @override
  String get createNewPassword => 'إنشاء كلمة مرور جديدة';

  @override
  String get chooseNewPassword => 'اختر كلمة مرور جديدة وأكّدها أدناه.';

  @override
  String get resetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get passwordResetSuccess => 'تمت إعادة تعيين كلمة المرور بنجاح.';

  @override
  String get continueAction => 'متابعة';

  @override
  String get acceptPrivacyNotice =>
      'أوافق على إشعار الخصوصية وأوافق على استخدام هذا التطبيق.';

  @override
  String get acceptEnterpriseConsent => 'أوافق على إرسال طلب تسجيل هذه الجهة.';

  @override
  String get pleaseAcceptPrivacy =>
      'يُرجى الموافقة على إشعار الخصوصية والموافقة';

  @override
  String get pleaseAcceptConsent => 'يُرجى الموافقة على الإشعار';

  @override
  String get register => 'تسجيل';

  @override
  String get lostAndFound => 'المفقودات والمعثورات';

  @override
  String requiredField(String fieldName) {
    return 'حقل $fieldName مطلوب';
  }

  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get validEmailRequired => 'أدخل عنوان بريد إلكتروني صالحًا';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get phoneRequired => 'رقم الهاتف مطلوب';

  @override
  String get validPhoneRequired => 'أدخل رقم هاتف صالحًا';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get pleaseConfirmPassword => 'تأكيد كلمة المرور مطلوب';

  @override
  String get whatWouldYouLikeToPost => 'ما الذي تريد نشره؟';

  @override
  String get iLostSomething => 'لقد أضعت شيئًا';

  @override
  String get iFoundSomething => 'لقد عثرت على شيء';

  @override
  String get home => 'الرئيسية';

  @override
  String get browse => 'تصفح';

  @override
  String get browseIn => 'تصفح في';

  @override
  String get create => 'إنشاء';

  @override
  String get search => 'بحث';

  @override
  String get admin => 'المسؤول';

  @override
  String get community => 'المجتمع';

  @override
  String get dashboard => 'لوحة التحكم';

  @override
  String get yourCommunities => 'مجتمعاتك';

  @override
  String get discoverCommunities => 'اكتشف المجتمعات';

  @override
  String get searchCommunities => 'ابحث عن المجتمعات';

  @override
  String get goodMorning => 'صباح الخير،';

  @override
  String get goodAfternoon => 'مساء الخير،';

  @override
  String get goodEvening => 'مساء الخير،';

  @override
  String newPostsToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منشور جديد اليوم',
      many: '$count منشورًا جديدًا اليوم',
      few: '$count منشورات جديدة اليوم',
      two: 'منشوران جديدان اليوم',
      one: 'منشور جديد واحد اليوم',
      zero: 'لا توجد منشورات جديدة اليوم',
    );
    return '$_temp0';
  }

  @override
  String get liveNow => 'مباشر الآن';

  @override
  String get enterprise => 'مؤسسة';

  @override
  String get transport => 'النقل';

  @override
  String get campus => 'الحرم الجامعي';

  @override
  String get sportsCenter => 'مركز رياضي';

  @override
  String get scientificInstitution => 'مؤسسة علمية';

  @override
  String get open => 'فتح';

  @override
  String get join => 'انضمام';

  @override
  String get lostItems => 'المفقودات';

  @override
  String get foundItems => 'المعثرات';

  @override
  String get noLostItemsFound => 'لم يتم العثور على أغراض مفقودة';

  @override
  String get noFoundItemsFound => 'لم يتم العثور على أغراض معثور عليها';

  @override
  String get all => 'الكل';

  @override
  String get lost => 'مفقود';

  @override
  String get found => 'معثور عليه';

  @override
  String get item => 'غرض';

  @override
  String statusItem(String status) {
    return 'غرض $status';
  }

  @override
  String get itemName => 'اسم الغرض';

  @override
  String get whereDidYouLoseIt => 'أين أضعته؟';

  @override
  String get whereDidYouFindIt => 'أين عثرت عليه؟';

  @override
  String get communityName => 'اسم المجتمع';

  @override
  String get category => 'الفئة';

  @override
  String get phones => 'هواتف';

  @override
  String get accessories => 'إكسسوارات';

  @override
  String get keys => 'مفاتيح';

  @override
  String get tech => 'أجهزة تقنية';

  @override
  String get wallets => 'محافظ';

  @override
  String get walletsAndCards => 'محافظ وبطاقات';

  @override
  String get bags => 'حقائب';

  @override
  String get documents => 'مستندات';

  @override
  String get clothing => 'ملابس';

  @override
  String get other => 'أخرى';

  @override
  String get description => 'الوصف';

  @override
  String get location => 'الموقع';

  @override
  String get dateLost => 'تاريخ الفقدان';

  @override
  String get dateFound => 'تاريخ العثور';

  @override
  String get selectDate => 'اختر التاريخ';

  @override
  String get ownerContactInformation => 'معلومات التواصل مع المالك';

  @override
  String get yourContactInfo => 'معلومات التواصل معك';

  @override
  String get name => 'الاسم';

  @override
  String get phoneOrEmail => 'رقم الهاتف أو البريد الإلكتروني';

  @override
  String get phoneOrEmailShort => 'الهاتف أو البريد الإلكتروني';

  @override
  String get postLostItem => 'نشر غرض مفقود';

  @override
  String get postFoundItem => 'نشر غرض معثور عليه';

  @override
  String get postLostItemAction => 'نشر الغرض المفقود';

  @override
  String get postFoundItemAction => 'نشر الغرض المعثور عليه';

  @override
  String get pleaseSelectCategory => 'يُرجى اختيار فئة';

  @override
  String get pleaseSelectDateLost => 'يُرجى اختيار تاريخ الفقدان';

  @override
  String get pleaseSelectDateFound => 'يُرجى اختيار تاريخ العثور';

  @override
  String get lostItemSubmitted =>
      'تم إرسال بلاغ الغرض المفقود بنجاح في الوضع التجريبي';

  @override
  String get foundItemSubmitted => 'تم إرسال بلاغ الغرض المعثور عليه';

  @override
  String get foundItemSubmittedMessage =>
      'تم إرسال بلاغ الغرض المعثور عليه بنجاح في الوضع التجريبي.';

  @override
  String get ok => 'حسنًا';

  @override
  String get addPhoto => 'إضافة صورة';

  @override
  String get blackSamsungPhone => 'هاتف سامسونج أسود';

  @override
  String get universityLibrary => 'مكتبة الجامعة';

  @override
  String get exampleEnsiaCampus => 'مثال: حرم إنسيا';

  @override
  String get blackPhoneBlueCase => 'هاتف أسود بغطاء أزرق';

  @override
  String get carKeysRedTag => 'مثال: مفاتيح سيارة مع ميدالية حمراء';

  @override
  String get communityLocationHint => 'الموقع داخل هذا المجتمع';

  @override
  String get dateFormatHint => 'يوم / شهر / سنة';

  @override
  String get itemDescriptionHint =>
      'اللون أو العلامة التجارية أو أي تفاصيل تساعد على تحديد الغرض.';

  @override
  String get yourName => 'اسمك';

  @override
  String get ownerContactHint => 'كيفية تواصل المالك معك';

  @override
  String get createYourCommunity => 'إنشاء مجتمعك';

  @override
  String get centralMetroStation => 'محطة المترو المركزية';

  @override
  String get briefCommunityDescription => 'اكتب وصفًا موجزًا للمجتمع';

  @override
  String get addressOrArea => 'العنوان أو المنطقة التي يغطيها المجتمع';

  @override
  String get communityDescription => 'وصف المجتمع';

  @override
  String get requestSubmitted => 'تم إرسال الطلب';

  @override
  String inCommunity(String communityName) {
    return 'في $communityName';
  }

  @override
  String get communityRequestSubmittedMessage =>
      'تم إرسال طلبك. ستنتقل هذه النسخة التجريبية إلى لوحة تحكم المجتمع خلال 10 ثوانٍ. لا يعني ذلك أن المسؤول وافق على مجتمعك أو فعّله؛ فما زال التحقق اليدوي مطلوبًا.';

  @override
  String get searchLostItems => 'ابحث عن المفقودات';

  @override
  String get searchFoundItems => 'ابحث عن المعثورات';

  @override
  String get searchItems => 'ابحث عن الأغراض';

  @override
  String get postedItems => 'الأغراض المنشورة';

  @override
  String get yourPostedItems => 'الأغراض التي نشرتها';

  @override
  String get yourLostItems => 'أغراضك المفقودة';

  @override
  String get backToProfile => 'العودة إلى الملف الشخصي';

  @override
  String get postedYesterday => 'نُشر أمس';

  @override
  String postedDaysAgo(int count) {
    return 'نُشر قبل $count يومًا';
  }

  @override
  String postedHoursAgo(int count) {
    return 'نُشر قبل $count ساعة';
  }

  @override
  String postedMinutesAgo(int count) {
    return 'نُشر قبل $count دقيقة';
  }

  @override
  String get postedJustNow => 'نُشر للتو';

  @override
  String get now => 'الآن';

  @override
  String minutesAgoShort(int count) {
    return 'قبل $count د';
  }

  @override
  String hoursAgoShort(int count) {
    return 'قبل $count س';
  }

  @override
  String daysAgoShort(int count) {
    return 'قبل $count ي';
  }

  @override
  String get noPhoneAvailable => 'لا يتوفر رقم هاتف لهذا الغرض.';

  @override
  String get couldNotOpenMessaging => 'تعذّر فتح تطبيق المراسلة لهذا الغرض.';

  @override
  String get couldNotStartCall => 'تعذّر بدء مكالمة بخصوص هذا الغرض.';

  @override
  String get messageTheFinder => 'مراسلة الشخص الذي عثر على الغرض';

  @override
  String get messageTheReporter => 'مراسلة مقدّم البلاغ';

  @override
  String get callTheFinder => 'الاتصال بالشخص الذي عثر على الغرض';

  @override
  String get callTheReporter => 'الاتصال بمقدّم البلاغ';

  @override
  String get finderName => 'اسم الشخص الذي عثر عليه';

  @override
  String get reporterName => 'اسم مقدّم البلاغ';

  @override
  String get noAdditionalDetails => 'لم تتم إضافة تفاصيل أخرى.';

  @override
  String get settingsTooltip => 'الإعدادات';

  @override
  String get changePhotoTooltip => 'تغيير الصورة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get close => 'إغلاق';

  @override
  String get delete => 'حذف';

  @override
  String get remove => 'إزالة';

  @override
  String get approve => 'موافقة';

  @override
  String get reject => 'رفض';

  @override
  String get edit => 'تعديل';

  @override
  String get add => 'إضافة';

  @override
  String get viewCommunityPage => 'عرض صفحة المجتمع';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get reportLostItem => 'الإبلاغ عن غرض مفقود';

  @override
  String get postFoundThing => 'نشر غرض معثور عليه';

  @override
  String get accessDenied => 'الوصول مرفوض';

  @override
  String get noPermission => 'ليس لديك إذن لعرض هذه الصفحة.';

  @override
  String get searchPageDescription =>
      'تصفح وابحث عن الأغراض المفقودة والمعثور عليها بالكلمة المفتاحية أو الفئة أو الموقع.';

  @override
  String get createPageDescription =>
      'أبلغ عن غرض مفقود أو انشر غرضًا عثرت عليه.';

  @override
  String get profilePageDescription => 'حسابك ومنشوراتك وإعداداتك.';

  @override
  String get adminDashboard => 'لوحة تحكم المسؤول';

  @override
  String get communityAdmin => 'مسؤول المجتمع';

  @override
  String get adminDashboardDescription =>
      'إدارة المستخدمين والمجتمعات والبلاغات على مستوى المنصة.';

  @override
  String get communityAdminDescription => 'إدارة الأغراض والأعضاء في مجتمعك.';

  @override
  String get devMockRole => 'للمطور · دور تجريبي';

  @override
  String get deleteCategoryQuestion => 'هل تريد حذف الفئة؟';

  @override
  String categoryRemovedMessage(String name) {
    return 'ستتم إزالة «$name» من القائمة.';
  }

  @override
  String get categories => 'الفئات';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئة',
      many: '$count فئة',
      few: '$count فئات',
      two: 'فئتان',
      one: 'فئة واحدة',
      zero: 'لا توجد فئات',
    );
    return '$_temp0';
  }

  @override
  String get categoryName => 'اسم الفئة';

  @override
  String get addCategory => 'إضافة فئة';

  @override
  String get editCategory => 'تعديل الفئة';

  @override
  String get nameRequired => 'الاسم مطلوب';

  @override
  String get categoryAlreadyExists => 'هذه الفئة موجودة بالفعل';

  @override
  String get noCategoriesYet => 'لا توجد فئات بعد. أضف فئة للبدء.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get categoriesLoadError =>
      'تعذّر تحميل الفئات. تحقق من الاتصال أو الأذونات ثم حاول مرة أخرى.';

  @override
  String get categoriesPermissionDenied =>
      'لا تسمح جلستك الحالية بإدارة الفئات. تتطلب الإدارة مستخدمًا مسجّل الدخول بصلاحيات مسؤول.';

  @override
  String get categoriesActionError =>
      'تعذّر إكمال التغيير على الفئة. تحقق من الأذونات ثم حاول مرة أخرى.';

  @override
  String get categoryCreatedSuccessfully => 'تمت إضافة الفئة.';

  @override
  String get categoryUpdatedSuccessfully => 'تم تحديث الفئة.';

  @override
  String get categoryDeletedSuccessfully => 'تم حذف الفئة.';

  @override
  String get categoryStatusUpdatedSuccessfully => 'تم تحديث حالة الفئة.';

  @override
  String get categoryActive => 'نشطة';

  @override
  String get categoryInactive => 'غير نشطة';

  @override
  String get pending => 'قيد الانتظار';

  @override
  String get accepted => 'مقبول';

  @override
  String get rejected => 'مرفوض';

  @override
  String get changeCommunityStatusQuestion => 'هل تريد تغيير حالة المجتمع؟';

  @override
  String communityStatusChangeMessage(String communityName, String status) {
    return 'ستتغير حالة «$communityName» إلى $status.';
  }

  @override
  String get noCommunitiesHere => 'لا توجد مجتمعات هنا';

  @override
  String createdByDate(String creator, String date) {
    return 'أنشأه $creator • $date';
  }

  @override
  String get clickToViewCommunityDetails => 'اضغط لعرض تفاصيل المجتمع';

  @override
  String get communityInformation => 'معلومات المجتمع';

  @override
  String get currentStatus => 'الحالة الحالية';

  @override
  String get communityStatistics => 'إحصاءات المجتمع';

  @override
  String get changeCommunityStatus => 'تغيير حالة المجتمع';

  @override
  String get communityStatusChangeHelp =>
      'يمكنك تغيير هذه الحالة في أي وقت، حتى لو سبق رفض المجتمع.';

  @override
  String get communitiesJoined => 'المجتمعات التي انضم إليها';

  @override
  String registeredDate(String date) {
    return 'تاريخ التسجيل: $date';
  }

  @override
  String communitiesList(String names) {
    return 'المجتمعات: $names';
  }

  @override
  String get communities => 'المجتمعات';

  @override
  String communitiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجتمع',
      many: '$count مجتمعًا',
      few: '$count مجتمعات',
      two: 'مجتمعان',
      one: 'مجتمع واحد',
      zero: 'لا توجد مجتمعات',
    );
    return '$_temp0';
  }

  @override
  String get members => 'الأعضاء';

  @override
  String get lostItemsLabel => 'المفقودات';

  @override
  String get foundItemsLabel => 'المعثرات';

  @override
  String membersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضوًا',
      few: '$count أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: 'لا يوجد أعضاء',
    );
    return '$_temp0';
  }

  @override
  String get itemsManagement => 'إدارة الأغراض';

  @override
  String totalItemsCount(int count) {
    return 'إجمالي الأغراض: $count';
  }

  @override
  String get searchItemOrPlace => 'ابحث باسم الغرض أو الموقع...';

  @override
  String get resetFilters => 'إعادة ضبط عوامل التصفية';

  @override
  String get noItemsMatchFilters => 'لا توجد أغراض تطابق عوامل التصفية.';

  @override
  String get whoTookThisItem => 'من استلم هذا الغرض؟';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get phoneOptional => 'الهاتف (اختياري)';

  @override
  String get markAsClaimed => 'تحديد على أنه مستلَم';

  @override
  String get markAsUnclaimedQuestion => 'هل تريد تحديده على أنه غير مستلَم؟';

  @override
  String get noItemsYet => 'لا توجد أغراض حتى الآن';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get yourProfile => 'ملفك الشخصي';

  @override
  String get itemDetails => 'تفاصيل الغرض';

  @override
  String get lostItemDetails => 'تفاصيل الغرض المفقود';

  @override
  String get date => 'التاريخ';

  @override
  String get role => 'الدور';

  @override
  String get user => 'مستخدم';

  @override
  String get administrator => 'مسؤول';

  @override
  String get status => 'الحالة';

  @override
  String get active => 'نشط';

  @override
  String get adminAccount => 'حساب المسؤول';

  @override
  String get goodMorningGreeting => 'صباح الخير،';

  @override
  String get goodAfternoonGreeting => 'مساء الخير،';

  @override
  String get goodEveningGreeting => 'مساء الخير،';

  @override
  String get communityItemListTitle => 'الأغراض المفقودة والمعثور عليها';

  @override
  String get browseSubtitle => 'تصفح';

  @override
  String get reportDetails => 'تفاصيل البلاغ';

  @override
  String dateLabel(String date) {
    return 'التاريخ: $date';
  }

  @override
  String get whoRecoveredThisItem => 'من استعاد هذا الغرض؟';

  @override
  String get receiverFullName => 'الاسم الكامل للمستلم';

  @override
  String get recordHandover => 'تسجيل التسليم';

  @override
  String get markAsResolved => 'تحديد على أنه تمت معالجته';

  @override
  String get rejectReturnReportQuestion => 'هل تريد رفض بلاغ إعادة الغرض؟';

  @override
  String get removeThisReportQuestion => 'هل تريد إزالة هذا البلاغ؟';

  @override
  String get addPhotoAction => 'إضافة صورة';

  @override
  String get verify => 'تحقق';

  @override
  String get unpin => 'إلغاء التثبيت';

  @override
  String get pinToTop => 'تثبيت في الأعلى';

  @override
  String get removeReport => 'إزالة البلاغ';

  @override
  String get removeMemberQuestion => 'هل تريد إزالة العضو؟';

  @override
  String get approveRequestQuestion => 'هل تريد الموافقة على الطلب؟';

  @override
  String get rejectRequestQuestion => 'هل تريد رفض الطلب؟';

  @override
  String get searchMembers => 'ابحث عن الأعضاء';

  @override
  String communityMembersCount(int count) {
    return '$count في المجتمع';
  }

  @override
  String get communityInformationSaved => 'تم حفظ معلومات المجتمع';

  @override
  String get deleteCommunityQuestion => 'هل تريد حذف المجتمع؟';

  @override
  String get communitySettings => 'إعدادات المجتمع';

  @override
  String get manage => 'إدارة';

  @override
  String get address => 'العنوان';

  @override
  String get communityGuidelines => 'إرشادات المجتمع';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get requireApprovalToJoin => 'اشتراط الموافقة على الانضمام';

  @override
  String get restoreMockCommunity => 'استعادة المجتمع التجريبي';

  @override
  String get couldNotOpenPhotoPicker => 'تعذّر فتح أداة اختيار الصور';

  @override
  String get pendingReview => 'قيد المراجعة';

  @override
  String get newAnnouncement => 'إعلان جديد';

  @override
  String get messageToCommunity => 'رسالة إلى مجتمعك';

  @override
  String get editCommunity => 'تعديل المجتمع';

  @override
  String get communityStatusOpen => 'مفتوح';

  @override
  String get communityStatusPending => 'قيد المراجعة';

  @override
  String get postAnnouncement => 'نشر الإعلان';

  @override
  String itemsCount(int count) {
    return '$count أغراض';
  }

  @override
  String membersInCommunity(int count) {
    return '$count في المجتمع';
  }

  @override
  String get findyAdmin => 'إدارة Findy';

  @override
  String get findyCommunity => 'مجتمع Findy';

  @override
  String get manageFindyPlatform => 'إدارة منصة Findy';

  @override
  String get welcomeToFindy => 'مرحبًا بك في Findy';

  @override
  String get findyTagline => 'نساعد الناس على العثور على ما يهمهم.';

  @override
  String get mainApp => 'التطبيق الرئيسي';

  @override
  String get foundItemsTitle => 'المعثرات';

  @override
  String get items => 'الأغراض';

  @override
  String get groups => 'المجموعات';

  @override
  String get people => 'الأشخاص';

  @override
  String get totalMembers => 'إجمالي الأعضاء';

  @override
  String get totalCommunities => 'إجمالي المجتمعات';

  @override
  String get totalLostItems => 'إجمالي المفقودات';

  @override
  String get totalFoundItems => 'إجمالي المعثورات';

  @override
  String get pendingRequests => 'الطلبات قيد الانتظار';

  @override
  String get recentlyFoundItems => 'المعثرات حديثًا';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get pendingCommunityRequests => 'طلبات المجتمعات قيد الانتظار';

  @override
  String get review => 'مراجعة';

  @override
  String get noPendingRequests => 'لا توجد طلبات قيد الانتظار';

  @override
  String get placeholderAdminProfile =>
      'ملف شخصي مؤقت. ستُضاف إعدادات الحساب لاحقًا.';

  @override
  String get type => 'النوع';

  @override
  String get claimStatus => 'حالة الاستلام';

  @override
  String get allCategories => 'جميع الفئات';

  @override
  String get allLocations => 'جميع المواقع';

  @override
  String resultsFound(int count) {
    return 'عدد النتائج: $count';
  }

  @override
  String get selectClaimDate => 'اختر تاريخ الاستلام';

  @override
  String get claimDate => 'تاريخ الاستلام';

  @override
  String recordRecoveredPerson(String itemName) {
    return 'سجّل اسم الشخص الذي استعاد «$itemName».';
  }

  @override
  String claimedBy(String name) {
    return 'استلمه $name';
  }

  @override
  String get claimedByLabel => 'تم الاستلام بواسطة';

  @override
  String get claimedOn => 'تاريخ الاستلام';

  @override
  String get markAsUnclaimed => 'تحديد على أنه غير مستلَم';

  @override
  String removeRecordedClaimerMessage(String name) {
    return 'ستتم إزالة اسم المستلم المسجّل ($name)، وسيظهر الغرض مجددًا على أنه بانتظار مالكه.';
  }

  @override
  String get communityDeleted => 'تم حذف المجتمع';

  @override
  String get communityNoLongerExists => 'لم يعد هذا المجتمع موجودًا.';

  @override
  String get thisFieldIsRequired => 'هذا الحقل مطلوب';

  @override
  String get recentLostAndFound => 'أحدث المفقودات والمعثورات';

  @override
  String get recentActivity => 'النشاط الأخير';

  @override
  String get yourCommunity => 'مجتمعك';

  @override
  String get lostReports => 'بلاغات المفقودات';

  @override
  String get foundReports => 'بلاغات المعثورات';

  @override
  String get noMembersFound => 'لم يتم العثور على أعضاء';

  @override
  String joinedDate(String date) {
    return 'تاريخ الانضمام: $date';
  }

  @override
  String get removeMemberAction => 'إزالة العضو';

  @override
  String get publicCommunityApprovalHint =>
      'هذا المجتمع عام، لذا ينضم الأشخاص إليه فورًا. فعّل «اشتراط الموافقة» في الإعدادات لمراجعة الطلبات الجديدة.';

  @override
  String requestedDate(String date) {
    return 'تاريخ الطلب: $date';
  }

  @override
  String memberCountTab(int count) {
    return 'الأعضاء ($count)';
  }

  @override
  String requestCountTab(int count) {
    return 'الطلبات ($count)';
  }

  @override
  String get communityPhoto => 'صورة المجتمع';

  @override
  String get nameIsRequired => 'الاسم مطلوب';

  @override
  String get descriptionIsRequired => 'الوصف مطلوب';

  @override
  String get communityGuidelinesHelper =>
      'ما يمكن للأعضاء نشره والسلوك المتوقع منهم.';

  @override
  String get membership => 'العضوية';

  @override
  String get privateApprovalDescription => 'خاص: توافق على كل طلب أو ترفضه.';

  @override
  String get publicJoinDescription => 'عام: يمكن لأي شخص الانضمام فورًا.';

  @override
  String get communityStatus => 'حالة المجتمع';

  @override
  String get approvedByFindyAdmin =>
      'وافق عليه مسؤول Findy. يظهر للمستخدمين ومتاح للانضمام.';

  @override
  String get dangerZone => 'منطقة الخطر';

  @override
  String get deletingCommunityDescription =>
      'يؤدي حذف المجتمع إلى إزالة أعضائه وبلاغاته.';

  @override
  String get noItemsMatch => 'لا توجد أغراض مطابقة';

  @override
  String reportedByWithName(String name) {
    return 'أبلغ عنه: $name';
  }

  @override
  String reporterPhoneLabel(String phone) {
    return 'هاتف المُبلّغ: $phone';
  }

  @override
  String reportedOn(String date) {
    return 'تاريخ البلاغ: $date';
  }

  @override
  String get handoverInformationRecorded => 'تم تسجيل معلومات التسليم';

  @override
  String recordWhoReceived(String itemName) {
    return 'سجّل اسم من استلم «$itemName».';
  }

  @override
  String get reportDate => 'تاريخ البلاغ';

  @override
  String get returnReportedByMember => 'أبلغ أحد الأعضاء عن إعادة الغرض';

  @override
  String get recoveryInformation => 'معلومات الاستعادة';

  @override
  String get recoveryDate => 'تاريخ الاستعادة';

  @override
  String get handoverInformation => 'معلومات التسليم';

  @override
  String get receiverPhone => 'هاتف المستلم';

  @override
  String get handoverDate => 'تاريخ التسليم';

  @override
  String get updateHandoverInformation => 'تحديث معلومات التسليم';

  @override
  String get recordWhoTookThisItem => 'سجّل اسم من أخذ هذا الغرض';

  @override
  String rejectReturnDescription(String member) {
    return 'ستعود حالة الغرض إلى «مفتوح». ولن يُسجّل $member على أنه استلمه.';
  }

  @override
  String removeReportDescription(String itemName) {
    return 'ستتم إزالة «$itemName» من المجتمع. استخدم هذا الخيار للبلاغات المزعجة أو غير اللائقة.';
  }

  @override
  String get returningItemRecipient => 'من استعاد هذا الغرض؟';

  @override
  String recordRecoveredItemPerson(String itemName) {
    return 'سجّل اسم من استعاد «$itemName».';
  }

  @override
  String get returnReceiverFullName => 'الاسم الكامل للمستلم';

  @override
  String get lostAndFoundItems => 'المفقودات والمعثورات';

  @override
  String get browseItemsSubtitle => 'تصفّح';

  @override
  String get phoneIsRequired => 'رقم الهاتف مطلوب';

  @override
  String get photoPickerError => 'تعذّر فتح أداة اختيار الصور';

  @override
  String get announce => 'إعلان';

  @override
  String get youHaveNoItems => 'ليس لديك أي أغراض حتى الآن.';

  @override
  String get changeStatus => 'تغيير الحالة';

  @override
  String get statusApproved => 'تمت الموافقة';

  @override
  String get statusOpen => 'مفتوح';

  @override
  String get statusResolved => 'تمت المعالجة';

  @override
  String get statusClaimed => 'تم الاستلام';

  @override
  String get statusUnclaimed => 'لم يتم الاستلام';

  @override
  String get phone => 'الهاتف';

  @override
  String get creator => 'المنشئ';

  @override
  String get requestDate => 'تاريخ الطلب';

  @override
  String get registered => 'تاريخ التسجيل';

  @override
  String get joined => 'تاريخ الانضمام';

  @override
  String get created => 'تاريخ الإنشاء';

  @override
  String get descriptionLabel => 'الوصف';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get communityLabel => 'المجتمع';

  @override
  String get finder => 'الشخص الذي عثر على الغرض';

  @override
  String get finderPhone => 'هاتف الشخص الذي عثر على الغرض';

  @override
  String get reportedBy => 'مقدّم البلاغ';

  @override
  String get reporterPhone => 'هاتف مقدّم البلاغ';

  @override
  String get receivedBy => 'المستلم';

  @override
  String get recoveredBy => 'الشخص الذي استعاد الغرض';

  @override
  String get note => 'ملاحظة';

  @override
  String get member => 'عضو';

  @override
  String get phoneOrEmailLabel => 'الهاتف أو البريد الإلكتروني';

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get findy => 'Findy';

  @override
  String removeMemberConfirmation(String name) {
    return 'ستتم إزالة $name من هذا المجتمع.';
  }

  @override
  String approveRequestConfirmation(String name) {
    return 'سينضم $name إلى المجتمع.';
  }

  @override
  String rejectRequestConfirmation(String name) {
    return 'لن يتمكن $name من الانضمام عبر هذا الطلب.';
  }

  @override
  String deleteCommunityConfirmation(String name) {
    return 'سيؤدي ذلك إلى حذف «$name» وإزالة جميع أعضائه وبلاغاته. لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get theMember => 'العضو';

  @override
  String get confirm => 'تأكيد';

  @override
  String get returned => 'تمت إعادته';

  @override
  String itemAtLocation(String status, String location) {
    return '$status في $location';
  }

  @override
  String activityAnnouncement(String message) {
    return 'إعلان: $message';
  }

  @override
  String activityHandoverRecorded(String itemName) {
    return 'تم تسجيل تسليم $itemName';
  }

  @override
  String activityMemberJoined(String name) {
    return 'انضم $name إلى المجتمع';
  }

  @override
  String get activityCommunityApproved => 'وافق مسؤول Findy على المجتمع';

  @override
  String get activityCommunityInformationUpdated => 'تم تحديث معلومات المجتمع';

  @override
  String get activityApprovalRequired => 'أصبح الانضمام يتطلب موافقة';

  @override
  String get activityCommunityNowPublic => 'أصبح المجتمع عامًا';

  @override
  String activityReportPinned(String itemName) {
    return 'تم تثبيت $itemName';
  }

  @override
  String activityReportUnpinned(String itemName) {
    return 'تم إلغاء تثبيت $itemName';
  }

  @override
  String activityItemRecovered(String itemName, String name) {
    return 'استعاد $name الغرض $itemName';
  }

  @override
  String activityItemHandedOver(String itemName, String name) {
    return 'تم تسليم $itemName إلى $name';
  }

  @override
  String activityReturnReportRejected(String itemName) {
    return 'تم رفض بلاغ إعادة $itemName';
  }

  @override
  String activityReportRemoved(String itemName) {
    return 'تمت إزالة البلاغ: $itemName';
  }

  @override
  String activityMemberRemoved(String name) {
    return 'تمت إزالة $name من المجتمع';
  }

  @override
  String activityJoinRequestRejected(String name) {
    return 'تم رفض طلب انضمام $name';
  }
}
