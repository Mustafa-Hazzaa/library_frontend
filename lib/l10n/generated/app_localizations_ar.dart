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
  String get total => 'الإجمالي';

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
}
