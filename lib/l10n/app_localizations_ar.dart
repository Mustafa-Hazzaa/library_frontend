// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'لباب ';

  @override
  String get home => 'الرئيسية';

  @override
  String books(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كتاب',
      many: 'كتابًا',
      few: 'كتب',
      two: 'كتابان',
      one: 'كتاب',
      zero: 'كتب',
    );
    return '$_temp0';
  }

  @override
  String get booksTab => 'الكتب';

  @override
  String get orders => 'الطلبات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get searchBooksHint => 'ابحث بالعنوان أو المؤلف أو التصنيف';

  @override
  String get filters => 'الفلاتر';

  @override
  String get clearFilter => 'إزالة الفلتر';

  @override
  String get sortByLabel => 'ترتيب حسب';

  @override
  String get sortLatest => 'الأحدث';

  @override
  String get sortTitle => 'العنوان';

  @override
  String get sortAuthor => 'المؤلف';

  @override
  String get sortAvailable => 'النسخ المتاحة';

  @override
  String get sortGenre => 'التصنيف';

  @override
  String availableCopies(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نسخة متاحة',
      many: '$count نسخة متاحة',
      few: '$count نسخ متاحة',
      two: 'نسختان متاحتان',
      one: 'نسخة واحدة متاحة',
      zero: 'غير متوفر',
    );
    return '$_temp0';
  }

  @override
  String totalCopies(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نسخة إجمالية',
      many: '$count نسخة إجمالية',
      few: '$count نسخ إجمالية',
      two: 'نسختان إجماليتان',
      one: 'نسخة واحدة إجمالية',
      zero: 'لا توجد نسخ إجمالية',
    );
    return '$_temp0';
  }

  @override
  String get noBooksFound => 'لم يتم العثور على كتب';

  @override
  String get loadingError => 'تعذر تحميل الكتب. يرجى المحاولة مرة أخرى.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get languageSectionTitle => 'المظهر واللغة';

  @override
  String get languageLabel => 'لغة التطبيق';

  @override
  String get languageSystem => 'النظام';

  @override
  String get languageEnglish => 'الإنجليزية';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageSystemDescription => 'يتبع إعداد لغة الجهاز.';

  @override
  String languageActiveDescription(Object code) {
    return 'رمز اللغة المحدد: $code';
  }

  @override
  String get searchBooksOrAuthors => 'ابحث عن الكتب أو المؤلفين';

  @override
  String get favoritesOnly => 'المفضلة فقط';

  @override
  String get minimumRating => 'أقل تقييم';

  @override
  String get available => 'متاح';

  @override
  String get unavailable => 'غير متاح';

  @override
  String get apply => 'تطبيق';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get any => 'أي';

  @override
  String get genre => 'التصنيف';

  @override
  String get addToCart => 'أضف إلى السلة';

  @override
  String writtenBy(String author) {
    return 'تأليف $author';
  }

  @override
  String get overview => 'نبذة عن الكتاب';

  @override
  String get readMore => 'اقرأ المزيد';

  @override
  String get readLess => 'اقرأ أقل';

  @override
  String get customerReviews => 'تقييمات القراء';

  @override
  String get youMayAlsoLike => 'قد يعجبك أيضاً';

  @override
  String get billBookTitle => 'فاتورة الكتب';

  @override
  String get billFlipUp => 'اقلب للأعلى';

  @override
  String get billStatusPending => 'قيد الانتظار';

  @override
  String get billStatusCancelled => 'ملغاة';

  @override
  String get billStatusApproved => 'موافق عليها';

  @override
  String get billStatusRejected => 'مرفوضة';

  @override
  String get billStatusFailed => 'فشلت';

  @override
  String get billStatusCompleted => 'مكتملة';

  @override
  String get billStatusActive => 'نشطة';

  @override
  String get billUsername => 'اسم المستخدم';

  @override
  String get orderId => 'رقم الطلب';

  @override
  String get orderDate => 'تاريخ الطلب';

  @override
  String get address => 'العنوان';

  @override
  String get pricePerBookPerDay => 'السعر / الكتاب / اليوم';

  @override
  String get rentalDays => 'أيام الإيجار';

  @override
  String get orderItems => 'الطلبات';

  @override
  String days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'يومان',
      one: 'يوم',
      zero: 'أيام',
    );
    return '$_temp0';
  }

  @override
  String get stampPending => 'قيد الانتظار';

  @override
  String get stampCancelled => 'ملغاة';

  @override
  String get stampApproved => 'موافق عليها';

  @override
  String get stampRejected => 'مرفوضة';

  @override
  String get stampFailed => 'فشلت';

  @override
  String get stampCompleted => 'مكتملة';

  @override
  String get stampActive => 'نشطة';

  @override
  String get total => 'الكلي';

  @override
  String get totalAmount => 'المبلغ الإجمالي';

  @override
  String get orderStatus => 'حالة الطلب';

  @override
  String get bookStatus => 'حالة الكتاب';

  @override
  String get all => 'الكل';

  @override
  String get itemPending => 'قيد الانتظار';

  @override
  String get itemReturned => 'تم الإرجاع';

  @override
  String get itemOverdue => 'متأخر';

  @override
  String get itemBorrowed => 'مُستعار';

  @override
  String get thanks => 'شكراً لك لاختيار لباب';

  @override
  String get reviewsTitle => 'التقييمات';

  @override
  String get couldNotLoadReviews => 'تعذر تحميل التقييمات.';

  @override
  String get noReviewsYet => 'لا توجد تقييمات بعد.';

  @override
  String get reviewFormComingSoon => 'نموذج التقييم قريباً.';

  @override
  String get writeReview => 'أضف تقييماً';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String reviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييم',
      many: '$count تقييماً',
      few: '$count تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
      zero: 'لا توجد تقييمات',
    );
    return '$_temp0';
  }

  @override
  String get profilePhone => 'رقم الهاتف';

  @override
  String get profileBirthDate => 'تاريخ الميلاد';

  @override
  String get profileNotSet => 'غير محدد';

  @override
  String get favoriteBooks => 'الكتب المفضلة';

  @override
  String get lubabPayBalance => 'رصيد لباب باي';

  @override
  String get chooseAvatar => 'اختر صورتك';

  @override
  String get save => 'حفظ';

  @override
  String get chooseAvatarTitle => 'اختر صورتك';

  @override
  String get noOrdersFound => 'لم يتم العثور على طلبات';

  @override
  String get timeToRead => 'حان وقت القراءة!';

  @override
  String get book => 'كتب';

  @override
  String get authBrandName => 'لباب';

  @override
  String get authBrandTagline => 'مكتبتك في جيبك';

  @override
  String get authCoverSubtitle => 'المكتبة';

  @override
  String get authCoverTap => 'اضغط للفتح';

  @override
  String get authCoverSemantics => 'افتح الكتاب';

  @override
  String get authBack => 'رجوع';

  @override
  String get authWelcomeBack => 'أهلاً بعودتك.';

  @override
  String get authWelcomeBackSub => 'أكمل من حيث توقفت.';

  @override
  String get authIdLabel => 'المعرف الخاص بك';

  @override
  String get authPasswordLabel => 'كلمة المرور';

  @override
  String get authPasswordHint => 'كلمة المرور الخاصة بك';

  @override
  String get authPasswordHint8 => '8 أحرف على الأقل';

  @override
  String get authShowPassword => 'إظهار كلمة المرور';

  @override
  String get authHidePassword => 'إخفاء كلمة المرور';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get authOpenShelf => 'افتح رفّي';

  @override
  String get authOrContinueWith => 'أو تابع باستخدام';

  @override
  String get authCardScan => 'البطاقة';

  @override
  String get authScannerSoon => 'ماسح البطاقة قريباً';

  @override
  String get authNewHere => 'جديد هنا؟';

  @override
  String get authCreateAccount => 'أنشئ حساباً';

  @override
  String get authGetCardTitle => 'احصل على بطاقة المكتبة.';

  @override
  String get authFullNameLabel => 'الاسم الكامل';

  @override
  String get authFullNameHint => 'اسمك الكامل';

  @override
  String get authEmailLabel => 'البريد الإلكتروني';

  @override
  String get authJoiningAs => 'أنضم بصفتي';

  @override
  String get authMemberStudent => 'طالب';

  @override
  String get authMemberStaff => 'موظف';

  @override
  String get authMemberGuest => 'زائر';

  @override
  String get authGetCardButton => 'احصل على بطاقتي';

  @override
  String get authOrSignUpWith => 'أو سجّل باستخدام';

  @override
  String get authAlreadyMember => 'لديك حساب بالفعل؟';

  @override
  String get authLogIn => 'تسجيل الدخول';

  @override
  String get authCardHeader => 'بطاقة المكتبة';

  @override
  String get authCardNamePlaceholder => 'اسمك هنا';

  @override
  String get authCardSince => 'عضو منذ اليوم';

  @override
  String get authForgotTitle => 'ضاع مكانك؟';

  @override
  String get authForgotSub => 'أدخل رقم هاتفك وسنرسل لك رمزاً لتعود إلى حسابك.';

  @override
  String get authSendReset => 'أرسل الرمز';

  @override
  String get authRememberedIt => 'تذكّرتها؟';

  @override
  String get authBackToLogin => 'العودة إلى تسجيل الدخول';

  @override
  String get authTapPlane => 'اضغط على الطائرة';

  @override
  String get authPlaneSemantics => 'ارمِ الطائرة الورقية';

  @override
  String get authCodeTitle => 'تحقّق من رسائلك.';

  @override
  String authCodeSub(String phoneNumber) {
    return 'أرسلنا رمزًا مكونًا من 6 أرقام إلى رقم هاتفك $phoneNumber. أدخله أدناه.';
  }

  @override
  String get authVerify => 'تحقّق من الرمز';

  @override
  String get authDidntGet => 'لم يصلك؟';

  @override
  String get authResend => 'أعد إرسال الرمز';

  @override
  String get authTapMailbox => 'اضغط على صندوق البريد';

  @override
  String get authMailboxSemantics => 'افتح صندوق البريد';

  @override
  String get authNewPassTitle => 'اكتب فصلاً جديداً.';

  @override
  String get authNewPassSub => 'اختر كلمة مرور لم تستخدمها من قبل.';

  @override
  String get authNewPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get authConfirmLabel => 'تأكيد كلمة المرور';

  @override
  String get authConfirmHint => 'اكتبها مرة أخرى';

  @override
  String get authSavePassword => 'احفظ كلمة المرور';

  @override
  String get authNewChapterTag => 'فصل جديد';

  @override
  String get authStrength0 => 'ابدأ بكتابة كلمة المرور الجديدة.';

  @override
  String get authStrength1 => 'ضعيفة. اجعلها أطول.';

  @override
  String get authStrength2 => 'تتحسّن. اخلط الأحرف الكبيرة والصغيرة.';

  @override
  String get authStrength3 => 'قوية. أضف رمزاً لتصبح مثالية.';

  @override
  String get authStrength4 => 'ممتازة.';

  @override
  String get authDoneTitle => 'أصبحت جاهزاً.';

  @override
  String get authDoneSub => 'رفّك بانتظارك. سجّل الدخول لتكمل من حيث توقفت.';

  @override
  String get authShelfReady => 'رفّك جاهز';

  @override
  String get authErrorInvalidCredentials => 'تحقق من رقم الهاتف وكلمة المرور.';

  @override
  String get authErrorEnterName => 'الرجاء إدخال اسمك.';

  @override
  String get authErrorInvalidEmail => 'أدخل بريداً إلكترونياً صالحاً.';

  @override
  String get authErrorWeakPassword => 'كلمة المرور تحتاج إلى 8 أحرف على الأقل.';

  @override
  String get authErrorEnterDigits => 'أدخل الأرقام الستة كاملة.';

  @override
  String get authErrorMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get authErrorGeneric => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String ratingOutOfFive(String rating) {
    return 'التقييم $rating من 5 نجوم';
  }

  @override
  String get cart => 'Cart';

  @override
  String get emptyCartMessage => 'ليس هناك كتب في عربة التسوق، أضف البعض';

  @override
  String get select => 'اختر';

  @override
  String get cancel => 'تراجع';

  @override
  String selectAll(int count) {
    return 'تحديد الكل ($count)';
  }

  @override
  String get bookRemoved => 'تمت ازالة الكتاب';

  @override
  String get undo => 'تراجع';

  @override
  String orderSelected(int count) {
    return 'الطلب المحدد($count)';
  }

  @override
  String get orderFailedMessage => 'لم نتمكن من ارسال الطلب، الرجاء اعادة المحاولة';

  @override
  String get orderSentMessage => 'تم ارسال الطلب، في انتظار الموافقة';

  @override
  String get view => 'القي نظرة';

  @override
  String get unavailableMessage => 'هذا الكتاب غير متوفر حاليا';

  @override
  String get thereMessage => 'الكتاب موجود مسبقا بالعربة';

  @override
  String get addedMessage => 'تم اضافة الكتاب للعربة';

  @override
  String get orderNow => 'اطلب الان';

  @override
  String price(String price) {
    return 'السعر $price';
  }

  @override
  String get orderConfirm => 'تأكيد الطلب';

  @override
  String get daysChoosing => 'حدد أيام استعارة كل كتاب. ';

  @override
  String get aboutTheDays => 'يبدأ حساب أيام الاستعارة من يوم الاستلام. ';

  @override
  String get location => 'الموقع';

  @override
  String get paymentMethod => 'طرق الدفع';

  @override
  String get cash => 'كاش';

  @override
  String get lubabPay => 'محفظة لباب';

  @override
  String get beforeBalanceCheck => 'سيتم تفقد محفظتك في الخطوة التالية';

  @override
  String confirmingBorrow(int count) {
    return 'تأكيد الاستعارة ($count)';
  }

  @override
  String get balanceReadingError => 'لم نتمكنمن قراءة رصيدك الحالي، الرجاء اعادة المحاولة. ';

  @override
  String get ok => 'تم';

  @override
  String get payLubab => 'الدفع باستخدام محفظة لباب؟';

  @override
  String get balance => 'رصيدك';

  @override
  String get orderTotal => 'المبلغ الكامل';

  @override
  String get afterPay => 'رصيدك بعد الدفع';

  @override
  String get pay => 'دفع';

  @override
  String get imbalance => 'لا يوجد رصيد كاف';

  @override
  String get need => 'ينقصك';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get authConfirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get authConfirmPasswordHint => 'أدخل كلمة المرور مرة أخرى';

  @override
  String get authPhoneNumberLabel => 'رقم الهاتف';

  @override
  String get enterYourAddress => 'أدخل عنوانك';

  @override
  String get birthDate => 'تاريخ الميلاد';

  @override
  String get birthDateIsRequired => 'تاريخ الميلاد مطلوب';

  @override
  String get nameOnlyLetters => 'يجب أن يحتوي الاسم على أحرف فقط';

  @override
  String get invalidPhoneNumber => 'يجب أن يبدأ رقم الهاتف بـ 09 ويتكون من 10 أرقام';

  @override
  String get continueWithGoogle => 'تابع باستخدام Google';

  @override
  String get authBirthDateHint => 'اختر تاريخ ميلادك';

  @override
  String get authWrongNumber => 'رقم خاطئ؟';

  @override
  String get authCodeSubPrefix => 'أرسلنا رمز التحقق إلى ';

  @override
  String get missingPhoneNumber => 'يرجى تقديم رقم هاتفك لتلقي رمز التحقق.';

  @override
  String get authCompleteTitle => 'أكمل ملفك الشخصي';

  @override
  String get authCompleteSub => 'املأ المعلومات المطلوبة لإكمال ملفك الشخصي.';

  @override
  String get authCompleteButton => 'أكمل الملف الشخصي';

  @override
  String get validationRequired => 'هذا الحقل مطلوب';

  @override
  String get validationNameLetters => 'يجب أن يحتوي الاسم على حروف فقط';

  @override
  String get validationEmail => 'أدخل بريدًا إلكترونيًا صحيحًا';

  @override
  String get validationPhone => 'أدخل رقم هاتف من 10 أرقام يبدأ بـ 09';

  @override
  String get validationPasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get validationBirthDate => 'تاريخ الميلاد مطلوب';

  @override
  String validationMaxLength(int length) {
    return 'الحد الأقصى $length حرفًا';
  }

  @override
  String validationMinLength(int length) {
    return 'الحد الأدنى $length أحرف';
  }

  @override
  String get wrongCode => 'الرمز غير صحيح أو منتهي الصلاحية.';

  @override
  String get codeExpired => 'انتهت صلاحية الرمز. يرجى طلب رمز جديد.';

  @override
  String get authErrorWrongCode => 'The code you entered is incorrect. Please try again.';

  @override
  String get authErrorCodeExpired => 'The code has expired. Please request a new one.';

  @override
  String get authInvalidBirthDate => 'تاريخ الميلاد غير صحيح.';

  @override
  String get authNeedLowercase => 'أضف حرفًا إنجليزيًا صغيرًا';

  @override
  String get authNeedUppercase => 'أضف حرفًا إنجليزيًا كبيرًا';

  @override
  String get authNeedNumber => 'أضف رقمًا';

  @override
  String get authNeedSymbol => 'أضف رمزًا';

  @override
  String get authNeedLength => 'استخدم 8 أحرف على الأقل';

  @override
  String get errorNetwork => 'تعذر الاتصال. تحقق من الإنترنت وحاول مجدداً.';

  @override
  String get errorServer => 'حدث خطأ من جهتنا. حاول مرة أخرى.';

  @override
  String get errorUnauthorized => 'ليس لديك صلاحية. حاول تسجيل الدخول مجدداً.';

  @override
  String get errorNotFound => 'لم نتمكن من العثور على المطلوب.';

  @override
  String get errorTooManyRequests => 'محاولات كثيرة. انتظر ثم حاول مجدداً.';

  @override
  String get validationPasswordStrength => 'استخدم أحرفاً إنجليزية كبيرة وصغيرة ورقماً ورمزاً.';

  @override
  String get errorPhoneRejected => 'رقم الهاتف غير صالح أو مستخدم مسبقاً.';

  @override
  String get errorEmailRejected => 'البريد الإلكتروني غير صالح أو مستخدم مسبقاً.';

  @override
  String get errorInvalidData => 'تحقق من المعلومات المدخلة.';

  @override
  String get errorAccountNotFound => 'لم يتم العثور على هذا الحساب.';

  @override
  String get chooseOnMap => 'اختر من الخريطة';

  @override
  String get confirmAddress => 'تأكيد';

  @override
  String get addressLookupFailed => 'تعذر الحصول على العنوان. حاول مرة أخرى.';

  @override
  String get pinHint => 'حرّك الخريطة لوضع الدبوس على عنوانك.';

  @override
  String get myLocation => 'موقعي';

  @override
  String get locationUnavailable => 'تعذر تحديد موقعك. شغّل GPS واسمح بالوصول إلى الموقع.';

  @override
  String get outsideDamascus => 'أنت خارج دمشق.';

  @override
  String get mapLoadFailed => 'تعذر تحميل الخريطة.';

  @override
  String get addressHelper => 'اختر موقعك من الخريطة وأضف التفاصيل (رقم المبنى، الطابق، إلخ.)';

  @override
  String get bookFormAddTitle => 'إضافة كتاب';

  @override
  String get bookFormEditTitle => 'تعديل الكتاب';

  @override
  String get bookFormCover => 'الغلاف';

  @override
  String get bookFormCoverHint => 'صورة اختيارية، حتى 5 ميغابايت';

  @override
  String get bookFormDetails => 'تفاصيل الكتاب';

  @override
  String get bookFormInfo => 'المعلومات';

  @override
  String get bookFormTitle => 'العنوان';

  @override
  String get bookFormDescription => 'الوصف';

  @override
  String get bookFormAuthor => 'المؤلف';

  @override
  String get bookFormYear => 'سنة النشر (اختياري)';

  @override
  String get bookFormTotal => 'عدد النسخ الكلي';

  @override
  String get bookFormAvailable => 'عدد النسخ المتاحة';

  @override
  String get bookFormSelectAuthor => 'اختر المؤلف';

  @override
  String get bookFormSelectGenre => 'اختر النوع';

  @override
  String get bookFormSearch => 'بحث';

  @override
  String get bookFormNoResults => 'لا توجد نتائج';

  @override
  String bookFormAddAuthor(String name) {
    return 'إضافة «$name» كمؤلف جديد';
  }

  @override
  String get bookFormRequired => 'هذا الحقل مطلوب';

  @override
  String get bookFormInvalidNumber => 'أدخل رقماً صحيحاً';

  @override
  String get bookFormInvalidYear => 'أدخل سنة صحيحة';

  @override
  String get bookFormAvailableMax => 'لا يمكن أن يزيد عن العدد الكلي';

  @override
  String get bookFormImageTooLarge => 'حجم الصورة أكبر من 5 ميغابايت';

  @override
  String get bookFormAddButton => 'إضافة الكتاب';

  @override
  String get bookFormSaveChanges => 'حفظ التعديلات';

  @override
  String get bookFormDelete => 'حذف';

  @override
  String get bookFormDeleteConfirm => 'حذف هذا الكتاب؟ لا يمكن التراجع.';

  @override
  String get bookFormCancel => 'إلغاء';

  @override
  String get bookFormSaveFailed => 'حدث خطأ، حاول مرة أخرى.';

  @override
  String get bookFormSaved => 'تم حفظ الكتاب';

  @override
  String get errorAlreadyReviewed => 'لقد قمت بتقييم هذا الكتاب مسبقاً.';

  @override
  String get reviewSubmittedSuccessfully => 'تم إرسال التقييم بنجاح';

  @override
  String get reviewCommentHint => 'شاركنا رأيك حول هذا الكتاب...';

  @override
  String get yourComment => 'تعليقك (اختياري)';

  @override
  String get submitReview => 'إرسال التقييم';

  @override
  String get howWouldYouRateThisBook => 'كيف تقيم هذا الكتاب؟';

  @override
  String get homeGreeting => 'مرحباً،';

  @override
  String get homeReturnSoon => 'اقترب موعد الإرجاع';

  @override
  String get homeReturnOverdue => 'تأخرت عن موعد الإرجاع';

  @override
  String homeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'متبقٍ $days يوم',
      many: 'متبقٍ $days يوماً',
      few: 'متبقٍ $days أيام',
      two: 'متبقٍ يومان',
      one: 'متبقٍ يوم واحد',
      zero: 'آخر موعد اليوم',
    );
    return '$_temp0';
  }

  @override
  String homeOverdueBy(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'متأخر بـ $days يوم',
      many: 'متأخر بـ $days يوماً',
      few: 'متأخر بـ $days أيام',
      two: 'متأخر بيومين',
      one: 'متأخر بيوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get homeGenres => 'تصفّح حسب التصنيف';

  @override
  String get homeRecent => 'صدرت حديثاً';

  @override
  String get homeTopRated => 'الأعلى تقييماً';

  @override
  String get homeSeeAll => 'عرض الكل';

  @override
  String get yourReview => 'تقييمك';

  @override
  String reviewBy(String name) {
    return 'تقييم من $name';
  }

  @override
  String get deleteReview => 'حذف التقييم';

  @override
  String get delete => 'حذف';

  @override
  String get deleteReviewConfirmTitle => 'حذف تقييمك؟';

  @override
  String get deleteReviewConfirmMessage => 'سيتم حذف تقييمك نهائياً. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get cancelReviewDelete => 'إلغاء';

  @override
  String get deleteReviewFailed => 'تعذر حذف التقييم. يرجى المحاولة مرة أخرى.';

  @override
  String get emailAlreadyExists => 'لديك بالفعل حساب؟ سجل الدخول من شاشة تسجيل الدخول.';

  @override
  String get bookDeleteTitle => 'حذف الكتاب';

  @override
  String bookDeleteConfirmNamed(String title) {
    return 'هل أنت متأكد من حذف «$title»؟';
  }

  @override
  String get bookDeleteFailed => 'تعذّر حذف الكتاب.';

  @override
  String get dashboardTitle => 'لوحة التحكم';

  @override
  String get dashboardFrom => 'من';

  @override
  String get dashboardTo => 'إلى';

  @override
  String get dashboardNow => 'الآن';

  @override
  String get dashboardUntilNow => 'حتى الآن';

  @override
  String get dashboardLast7 => '7 أيام';

  @override
  String get dashboardLast30 => '30 يوماً';

  @override
  String get dashboardThisMonth => 'هذا الشهر';

  @override
  String get dashboardProfit => 'الأرباح';

  @override
  String get dashboardEstimated => 'تقديري من الاستعارات';

  @override
  String get dashboardBorrowings => 'الاستعارات';

  @override
  String get dashboardNoRecords => 'لا توجد استعارات في هذه الفترة';

  @override
  String get logInIdHint => 'رقم الهاتف أو البريد الإلكتروني';

  @override
  String get deliveryStatus => 'حالة التوصيل';

  @override
  String get cancelOrder => 'إلغاء الطلب';

  @override
  String get paymentStatusPaid => 'مدفوع';

  @override
  String get paymentStatusUnpaid => 'غير مدفوع';

  @override
  String get cancelOrderTitle => 'إلغاء الطلب؟';

  @override
  String get cancelOrderConfirmation => 'هل أنت متأكد أنك تريد إلغاء هذا الطلب؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get cancelOrderFailed => 'تعذر إلغاء الطلب. يرجى المحاولة مرة أخرى.';

  @override
  String get goBack => 'العودة';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get unread => 'غير مقروءة';

  @override
  String get read => 'مقروءة';

  @override
  String get markAllAsRead => 'تحديد الكل كمقروء';

  @override
  String get noNotifications => 'لا توجد إشعارات هنا';

  @override
  String get notificationsError => 'تعذر تحميل الإشعارات. يرجى المحاولة مرة أخرى.';

  @override
  String get noConversationsFound => 'لم يتم العثور على محادثات';

  @override
  String get support => 'الدعم';

  @override
  String get failedToRefreshMessages => 'تعذر تحديث الرسائل';

  @override
  String get startConversationWithSupport => 'ابدأ محادثة مع الدعم';

  @override
  String get writeMessage => 'اكتب رسالة...';

  @override
  String get send => 'إرسال';

  @override
  String supportUser(String userId) {
    return 'المستخدم رقم $userId';
  }

  @override
  String supportConversation(int id, String status) {
    return 'المحادثة رقم $id • $status';
  }

  @override
  String get noMessagesYet => 'لا توجد رسائل بعد';

  @override
  String get adminOrderApprove => 'موافقة';

  @override
  String get adminOrderReject => 'رفض';

  @override
  String adminOrderUser(int id) {
    return 'مستخدم رقم $id';
  }

  @override
  String get adminOrdersEmpty => 'لا توجد طلبات هنا';

  @override
  String get adminOrderFailed => 'فشلت العملية، حاول مرة أخرى.';

  @override
  String get adminOrderApprovedMsg => 'تمت الموافقة على الطلب';

  @override
  String get adminOrderRejectedMsg => 'تم رفض الطلب';

  @override
  String get adminOrderShip => 'شحن';

  @override
  String get adminOrderDeliver => 'تم التسليم';

  @override
  String get adminOrderShippedMsg => 'تم تعليم الطلب كمشحون';

  @override
  String get adminOrderDeliveredMsg => 'تم تعليم الطلب كمسلَّم';

  @override
  String get adminDeliveryPending => 'بانتظار التجهيز';

  @override
  String get adminDeliveryPreparing => 'قيد التجهيز';

  @override
  String get adminDeliveryShipped => 'تم الشحن';

  @override
  String get adminDeliveryDelivered => 'تم التسليم';

  @override
  String get borrowReturn => 'إرجاع الكتاب';

  @override
  String borrowReturnConfirm(String title) {
    return 'هل تريد إرجاع «$title» الآن؟';
  }

  @override
  String get borrowReturnedMsg => 'تم إرسال طلب الإرجاع';

  @override
  String get walletTopUpTitle => 'تعبئة المحفظة';

  @override
  String get walletTopUpEntry => 'تعبئة محفظة مستخدم';

  @override
  String get walletPhone => 'رقم الهاتف';

  @override
  String get walletPhoneConfirm => 'أعد كتابة رقم الهاتف';

  @override
  String get walletAmount => 'المبلغ';

  @override
  String get walletContinue => 'متابعة';

  @override
  String get walletPhonesMismatch => 'رقم الهاتف غير متطابق';

  @override
  String get walletInvalidPhone => 'أدخل رقم هاتف صحيحاً';

  @override
  String get walletInvalidAmount => 'أدخل مبلغاً صحيحاً';

  @override
  String get walletUserNotFound => 'لا يوجد مستخدم بهذا الرقم';

  @override
  String walletConfirmMessage(String name, String phone, String amount) {
    return 'هل تريد تعبئة محفظة $name ($phone) بمبلغ $amount؟';
  }

  @override
  String get walletConfirm => 'تأكيد';

  @override
  String get walletTopUpDone => 'تمت تعبئة المحفظة';

  @override
  String billDue(String date) {
    return 'الاستحقاق $date';
  }

  @override
  String get dashboardClosestDue => 'الأقرب استحقاقاً';
}
