// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get book => 'Books';

  @override
  String get orders => 'Orders';

  @override
  String get profile => 'Profile';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageSectionTitle => 'Appearance & Language';

  @override
  String get languageLabel => 'App Language';

  @override
  String get languageSystemDescription =>
      'Following your device language setting.';

  @override
  String languageActiveDescription(Object code) {
    return 'Selected language code: $code';
  }

  @override
  String get generalSectionTitle => 'General';

  @override
  String get cartTitle => 'Cart';

  @override
  String get aboutAppTitle => 'About';
}
