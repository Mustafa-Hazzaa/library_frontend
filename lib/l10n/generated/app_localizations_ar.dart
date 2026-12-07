// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get book => 'كتب';

  @override
  String get orders => 'الطلبات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get languageSystem => 'النظام';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get languageSectionTitle => 'المظهر واللغة';

  @override
  String get languageLabel => 'لغة التطبيق';

  @override
  String get languageSystemDescription => 'يتبع إعداد لغة الجهاز.';

  @override
  String languageActiveDescription(Object code) {
    return 'رمز اللغة المحدد: $code';
  }

  @override
  String get generalSectionTitle => 'عام';

  @override
  String get cartTitle => 'السلة';

  @override
  String get aboutAppTitle => 'حول التطبيق';
}
