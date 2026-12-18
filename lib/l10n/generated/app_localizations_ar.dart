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
  String get book => 'كتب';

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
}
