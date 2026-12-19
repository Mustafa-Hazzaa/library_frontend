import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Lubab'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @books.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{books} =1{book} =2{books} other{books}}'**
  String books(int count);

  /// No description provided for @booksTab.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get booksTab;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @searchBooksHint.
  ///
  /// In en, this message translates to:
  /// **'Search by title, author or genre'**
  String get searchBooksHint;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @clearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get clearFilter;

  /// No description provided for @sortByLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortByLabel;

  /// No description provided for @sortLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get sortLatest;

  /// No description provided for @sortTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get sortTitle;

  /// No description provided for @sortAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get sortAuthor;

  /// No description provided for @sortAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available copies'**
  String get sortAvailable;

  /// No description provided for @sortGenre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get sortGenre;

  /// No description provided for @availableCopies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Unavailable} =1{1 copy available} =2{2 copies available} other{{count} copies available}}'**
  String availableCopies(num count);

  /// No description provided for @totalCopies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No copies in total} =1{1 copy in total} =2{2 copies in total} other{{count} copies in total}}'**
  String totalCopies(num count);

  /// No description provided for @noBooksFound.
  ///
  /// In en, this message translates to:
  /// **'No books found'**
  String get noBooksFound;

  /// No description provided for @loadingError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load books. Please try again.'**
  String get loadingError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @languageSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance & Language'**
  String get languageSectionTitle;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get languageLabel;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabic;

  /// No description provided for @languageSystemDescription.
  ///
  /// In en, this message translates to:
  /// **'Following your device language setting.'**
  String get languageSystemDescription;

  /// No description provided for @languageActiveDescription.
  ///
  /// In en, this message translates to:
  /// **'Selected language code: {code}'**
  String languageActiveDescription(Object code);

  /// No description provided for @searchBooksOrAuthors.
  ///
  /// In en, this message translates to:
  /// **'Search books or authors'**
  String get searchBooksOrAuthors;

  /// No description provided for @favoritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Favorites only'**
  String get favoritesOnly;

  /// No description provided for @minimumRating.
  ///
  /// In en, this message translates to:
  /// **'Minimum rating'**
  String get minimumRating;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// No description provided for @genre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get genre;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCart;

  /// No description provided for @writtenBy.
  ///
  /// In en, this message translates to:
  /// **'Written by {author}'**
  String writtenBy(String author);

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @readLess.
  ///
  /// In en, this message translates to:
  /// **'Read less'**
  String get readLess;

  /// No description provided for @customerReviews.
  ///
  /// In en, this message translates to:
  /// **'Customer Reviews'**
  String get customerReviews;

  /// No description provided for @youMayAlsoLike.
  ///
  /// In en, this message translates to:
  /// **'You May Also Like'**
  String get youMayAlsoLike;

  /// No description provided for @billBookTitle.
  ///
  /// In en, this message translates to:
  /// **'Bill Books'**
  String get billBookTitle;

  /// No description provided for @billFlipUp.
  ///
  /// In en, this message translates to:
  /// **'Flip up'**
  String get billFlipUp;

  /// No description provided for @billStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get billStatusPending;

  /// No description provided for @billStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get billStatusCancelled;

  /// No description provided for @billStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get billStatusApproved;

  /// No description provided for @billStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get billStatusRejected;

  /// No description provided for @billStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get billStatusFailed;

  /// No description provided for @billStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get billStatusCompleted;

  /// No description provided for @billStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get billStatusActive;

  /// No description provided for @billUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get billUsername;

  /// No description provided for @orderId.
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get orderId;

  /// No description provided for @orderDate.
  ///
  /// In en, this message translates to:
  /// **'Order Date'**
  String get orderDate;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @pricePerBookPerDay.
  ///
  /// In en, this message translates to:
  /// **'Price / book / day'**
  String get pricePerBookPerDay;

  /// No description provided for @rentalDays.
  ///
  /// In en, this message translates to:
  /// **'Rental days'**
  String get rentalDays;

  /// No description provided for @orderItems.
  ///
  /// In en, this message translates to:
  /// **'Order items'**
  String get orderItems;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{days} =1{day} =2{days} other{days}}'**
  String days(num count);

  /// No description provided for @stampPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get stampPending;

  /// No description provided for @stampCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get stampCancelled;

  /// No description provided for @stampApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get stampApproved;

  /// No description provided for @stampRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get stampRejected;

  /// No description provided for @stampFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get stampFailed;

  /// No description provided for @stampCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get stampCompleted;

  /// No description provided for @stampActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get stampActive;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get total;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @orderStatus.
  ///
  /// In en, this message translates to:
  /// **'Order status'**
  String get orderStatus;

  /// No description provided for @bookStatus.
  ///
  /// In en, this message translates to:
  /// **'Book status'**
  String get bookStatus;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @itemPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get itemPending;

  /// No description provided for @itemReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get itemReturned;

  /// No description provided for @itemOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get itemOverdue;

  /// No description provided for @itemBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get itemBorrowed;

  /// No description provided for @thanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for choosing Lubab'**
  String get thanks;

  /// No description provided for @reviewsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviewsTitle;

  /// No description provided for @couldNotLoadReviews.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load reviews.'**
  String get couldNotLoadReviews;

  /// No description provided for @noReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet.'**
  String get noReviewsYet;

  /// No description provided for @reviewFormComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Review form coming soon.'**
  String get reviewFormComingSoon;

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'Write a Review'**
  String get writeReview;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @reviewCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No reviews} =1{1 review} other{{count} reviews}}'**
  String reviewCount(int count);

  /// No description provided for @profilePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get profilePhone;

  /// No description provided for @profileBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get profileBirthDate;

  /// No description provided for @profileNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get profileNotSet;

  /// No description provided for @favoriteBooks.
  ///
  /// In en, this message translates to:
  /// **'Favorite books'**
  String get favoriteBooks;

  /// No description provided for @lubabPayBalance.
  ///
  /// In en, this message translates to:
  /// **'Lubab pay balance'**
  String get lubabPayBalance;

  /// No description provided for @chooseAvatar.
  ///
  /// In en, this message translates to:
  /// **'Choose your avatar'**
  String get chooseAvatar;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @chooseAvatarTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your avatar'**
  String get chooseAvatarTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
