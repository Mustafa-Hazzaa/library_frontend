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
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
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
  /// **'العربية'**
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
  /// **'Total'**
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

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No orders were found'**
  String get noOrdersFound;

  /// No description provided for @timeToRead.
  ///
  /// In en, this message translates to:
  /// **'It\'s time to read!'**
  String get timeToRead;

  /// No description provided for @book.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get book;

  /// No description provided for @authBrandName.
  ///
  /// In en, this message translates to:
  /// **'Lubab'**
  String get authBrandName;

  /// No description provided for @authBrandTagline.
  ///
  /// In en, this message translates to:
  /// **'Your library, in your pocket'**
  String get authBrandTagline;

  /// No description provided for @authCoverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'LIBRARY'**
  String get authCoverSubtitle;

  /// No description provided for @authCoverTap.
  ///
  /// In en, this message translates to:
  /// **'Tap to open'**
  String get authCoverTap;

  /// No description provided for @authCoverSemantics.
  ///
  /// In en, this message translates to:
  /// **'Open the book'**
  String get authCoverSemantics;

  /// No description provided for @authBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get authBack;

  /// No description provided for @authWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back.'**
  String get authWelcomeBack;

  /// No description provided for @authWelcomeBackSub.
  ///
  /// In en, this message translates to:
  /// **'Pick up where you left off.'**
  String get authWelcomeBackSub;

  /// No description provided for @authIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Identifier'**
  String get authIdLabel;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get authPasswordHint;

  /// No description provided for @authPasswordHint8.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get authPasswordHint8;

  /// No description provided for @authShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get authHidePassword;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authOpenShelf.
  ///
  /// In en, this message translates to:
  /// **'Open my shelf'**
  String get authOpenShelf;

  /// No description provided for @authOrContinueWith.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get authOrContinueWith;

  /// No description provided for @authCardScan.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get authCardScan;

  /// No description provided for @authScannerSoon.
  ///
  /// In en, this message translates to:
  /// **'Card scanner coming soon'**
  String get authScannerSoon;

  /// No description provided for @authNewHere.
  ///
  /// In en, this message translates to:
  /// **'New here?'**
  String get authNewHere;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get authCreateAccount;

  /// No description provided for @authGetCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Get your library card.'**
  String get authGetCardTitle;

  /// No description provided for @authFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get authFullNameLabel;

  /// No description provided for @authFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get authFullNameHint;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @authJoiningAs.
  ///
  /// In en, this message translates to:
  /// **'I\'m joining as'**
  String get authJoiningAs;

  /// No description provided for @authMemberStudent.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get authMemberStudent;

  /// No description provided for @authMemberStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get authMemberStaff;

  /// No description provided for @authMemberGuest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get authMemberGuest;

  /// No description provided for @authGetCardButton.
  ///
  /// In en, this message translates to:
  /// **'Get my library card'**
  String get authGetCardButton;

  /// No description provided for @authOrSignUpWith.
  ///
  /// In en, this message translates to:
  /// **'or sign up with'**
  String get authOrSignUpWith;

  /// No description provided for @authAlreadyMember.
  ///
  /// In en, this message translates to:
  /// **'Already a member?'**
  String get authAlreadyMember;

  /// No description provided for @authLogIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get authLogIn;

  /// No description provided for @authCardHeader.
  ///
  /// In en, this message translates to:
  /// **'LIBRARY CARD'**
  String get authCardHeader;

  /// No description provided for @authCardNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your name here'**
  String get authCardNamePlaceholder;

  /// No description provided for @authCardSince.
  ///
  /// In en, this message translates to:
  /// **'Member since today'**
  String get authCardSince;

  /// No description provided for @authForgotTitle.
  ///
  /// In en, this message translates to:
  /// **'Lost your place?'**
  String get authForgotTitle;

  /// No description provided for @authForgotSub.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number and we\'ll send you a code to get back in.'**
  String get authForgotSub;

  /// No description provided for @authSendReset.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get authSendReset;

  /// No description provided for @authRememberedIt.
  ///
  /// In en, this message translates to:
  /// **'Remembered it?'**
  String get authRememberedIt;

  /// No description provided for @authBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to log in'**
  String get authBackToLogin;

  /// No description provided for @authTapPlane.
  ///
  /// In en, this message translates to:
  /// **'TAP THE PLANE'**
  String get authTapPlane;

  /// No description provided for @authPlaneSemantics.
  ///
  /// In en, this message translates to:
  /// **'Toss the paper plane'**
  String get authPlaneSemantics;

  /// No description provided for @authCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your messages.'**
  String get authCodeTitle;

  /// No description provided for @authCodeSub.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to your phone number {phoneNumber}. Enter it below.'**
  String authCodeSub(String phoneNumber);

  /// No description provided for @authVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify code'**
  String get authVerify;

  /// No description provided for @authDidntGet.
  ///
  /// In en, this message translates to:
  /// **'Did not get it?'**
  String get authDidntGet;

  /// No description provided for @authResend.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get authResend;

  /// No description provided for @authTapMailbox.
  ///
  /// In en, this message translates to:
  /// **'TAP THE MAILBOX'**
  String get authTapMailbox;

  /// No description provided for @authMailboxSemantics.
  ///
  /// In en, this message translates to:
  /// **'Open the mailbox'**
  String get authMailboxSemantics;

  /// No description provided for @authNewPassTitle.
  ///
  /// In en, this message translates to:
  /// **'Write a new chapter.'**
  String get authNewPassTitle;

  /// No description provided for @authNewPassSub.
  ///
  /// In en, this message translates to:
  /// **'Choose a password you have not used before.'**
  String get authNewPassSub;

  /// No description provided for @authNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authNewPasswordLabel;

  /// No description provided for @authConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirmLabel;

  /// No description provided for @authConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Type it again'**
  String get authConfirmHint;

  /// No description provided for @authSavePassword.
  ///
  /// In en, this message translates to:
  /// **'Save password'**
  String get authSavePassword;

  /// No description provided for @authNewChapterTag.
  ///
  /// In en, this message translates to:
  /// **'NEW CHAPTER'**
  String get authNewChapterTag;

  /// No description provided for @authStrength0.
  ///
  /// In en, this message translates to:
  /// **'Start typing your new password.'**
  String get authStrength0;

  /// No description provided for @authStrength1.
  ///
  /// In en, this message translates to:
  /// **'Weak. Make it longer.'**
  String get authStrength1;

  /// No description provided for @authStrength2.
  ///
  /// In en, this message translates to:
  /// **'Getting there. Mix upper and lower case.'**
  String get authStrength2;

  /// No description provided for @authStrength3.
  ///
  /// In en, this message translates to:
  /// **'Strong. Add a symbol to make it perfect.'**
  String get authStrength3;

  /// No description provided for @authStrength4.
  ///
  /// In en, this message translates to:
  /// **'Perfect.'**
  String get authStrength4;

  /// No description provided for @authDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'You are all set.'**
  String get authDoneTitle;

  /// No description provided for @authDoneSub.
  ///
  /// In en, this message translates to:
  /// **'Your shelf is waiting. Log in to pick up where you left off.'**
  String get authDoneSub;

  /// No description provided for @authShelfReady.
  ///
  /// In en, this message translates to:
  /// **'YOUR SHELF IS READY'**
  String get authShelfReady;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Check your phone number and password.'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorEnterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name.'**
  String get authErrorEnterName;

  /// No description provided for @authErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email.'**
  String get authErrorInvalidEmail;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password needs at least 8 characters.'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorEnterDigits.
  ///
  /// In en, this message translates to:
  /// **'Enter all 6 digits.'**
  String get authErrorEnterDigits;

  /// No description provided for @authErrorMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two passwords do not match.'**
  String get authErrorMismatch;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authErrorGeneric;

  /// No description provided for @ratingOutOfFive.
  ///
  /// In en, this message translates to:
  /// **'Rating {rating} out of 5 stars'**
  String ratingOutOfFive(String rating);

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @emptyCartMessage.
  ///
  /// In en, this message translates to:
  /// **'No books in your cart yet, start adding some'**
  String get emptyCartMessage;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all ({count})'**
  String selectAll(int count);

  /// No description provided for @bookRemoved.
  ///
  /// In en, this message translates to:
  /// **'Book removed'**
  String get bookRemoved;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @orderSelected.
  ///
  /// In en, this message translates to:
  /// **'Order selected ({count})'**
  String orderSelected(int count);

  /// No description provided for @orderFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not send the order, try again'**
  String get orderFailedMessage;

  /// No description provided for @orderSentMessage.
  ///
  /// In en, this message translates to:
  /// **'Order sent, waiting for approval'**
  String get orderSentMessage;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @unavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'This book is not available right now'**
  String get unavailableMessage;

  /// No description provided for @thereMessage.
  ///
  /// In en, this message translates to:
  /// **'Already in your cart'**
  String get thereMessage;

  /// No description provided for @addedMessage.
  ///
  /// In en, this message translates to:
  /// **'Added to cart'**
  String get addedMessage;

  /// No description provided for @orderNow.
  ///
  /// In en, this message translates to:
  /// **'Order Now'**
  String get orderNow;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price {price}'**
  String price(String price);

  /// No description provided for @orderConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm your order'**
  String get orderConfirm;

  /// No description provided for @daysChoosing.
  ///
  /// In en, this message translates to:
  /// **'Choose how many days you want to keep each book. '**
  String get daysChoosing;

  /// No description provided for @aboutTheDays.
  ///
  /// In en, this message translates to:
  /// **'The days start counting when you receive it. '**
  String get aboutTheDays;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentMethod;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @lubabPay.
  ///
  /// In en, this message translates to:
  /// **'Lubab Pay'**
  String get lubabPay;

  /// No description provided for @beforeBalanceCheck.
  ///
  /// In en, this message translates to:
  /// **'Your wallet balance is checked in the next step.'**
  String get beforeBalanceCheck;

  /// No description provided for @confirmingBorrow.
  ///
  /// In en, this message translates to:
  /// **'Confirm borrow ({count})'**
  String confirmingBorrow(int count);

  /// No description provided for @balanceReadingError.
  ///
  /// In en, this message translates to:
  /// **'We could not read your balance. Try again.'**
  String get balanceReadingError;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @payLubab.
  ///
  /// In en, this message translates to:
  /// **'Pay with Lubab Pay?'**
  String get payLubab;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Your balance'**
  String get balance;

  /// No description provided for @orderTotal.
  ///
  /// In en, this message translates to:
  /// **'Order total'**
  String get orderTotal;

  /// No description provided for @afterPay.
  ///
  /// In en, this message translates to:
  /// **'Balance after paying'**
  String get afterPay;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @imbalance.
  ///
  /// In en, this message translates to:
  /// **'Not enough balance'**
  String get imbalance;

  /// No description provided for @need.
  ///
  /// In en, this message translates to:
  /// **'You need'**
  String get need;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @authConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirmPasswordLabel;

  /// No description provided for @authConfirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password again'**
  String get authConfirmPasswordHint;

  /// No description provided for @authPhoneNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get authPhoneNumberLabel;

  /// No description provided for @enterYourAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter your address'**
  String get enterYourAddress;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get birthDate;

  /// No description provided for @birthDateIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Birth date is required'**
  String get birthDateIsRequired;

  /// No description provided for @nameOnlyLetters.
  ///
  /// In en, this message translates to:
  /// **'Name must contain only letters'**
  String get nameOnlyLetters;

  /// No description provided for @invalidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number must start with 09 and contain 10 digits'**
  String get invalidPhoneNumber;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @authBirthDateHint.
  ///
  /// In en, this message translates to:
  /// **'Select your birth date'**
  String get authBirthDateHint;

  /// No description provided for @authWrongNumber.
  ///
  /// In en, this message translates to:
  /// **'Wrong number?'**
  String get authWrongNumber;

  /// No description provided for @authCodeSubPrefix.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification code to '**
  String get authCodeSubPrefix;

  /// No description provided for @missingPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please provide your phone number to receive the verification code.'**
  String get missingPhoneNumber;

  /// No description provided for @authCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get authCompleteTitle;

  /// No description provided for @authCompleteSub.
  ///
  /// In en, this message translates to:
  /// **'Fill in the required information to complete your profile.'**
  String get authCompleteSub;

  /// No description provided for @authCompleteButton.
  ///
  /// In en, this message translates to:
  /// **'Complete profile'**
  String get authCompleteButton;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validationRequired;

  /// No description provided for @validationNameLetters.
  ///
  /// In en, this message translates to:
  /// **'Name must contain only letters'**
  String get validationNameLetters;

  /// No description provided for @validationEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get validationEmail;

  /// No description provided for @validationPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a 10-digit phone number starting with 09'**
  String get validationPhone;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validationPasswordMismatch;

  /// No description provided for @validationBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth date is required'**
  String get validationBirthDate;

  /// No description provided for @validationMaxLength.
  ///
  /// In en, this message translates to:
  /// **'Maximum {length} characters'**
  String validationMaxLength(int length);

  /// No description provided for @validationMinLength.
  ///
  /// In en, this message translates to:
  /// **'Minimum {length} characters'**
  String validationMinLength(int length);

  /// No description provided for @wrongCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid or expired code.'**
  String get wrongCode;

  /// No description provided for @codeExpired.
  ///
  /// In en, this message translates to:
  /// **'The code has expired. Request a new one.'**
  String get codeExpired;

  /// No description provided for @authErrorWrongCode.
  ///
  /// In en, this message translates to:
  /// **'The code you entered is incorrect. Please try again.'**
  String get authErrorWrongCode;

  /// No description provided for @authErrorCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'The code has expired. Please request a new one.'**
  String get authErrorCodeExpired;

  /// No description provided for @authInvalidBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Invalid birth date'**
  String get authInvalidBirthDate;

  /// No description provided for @authNeedLowercase.
  ///
  /// In en, this message translates to:
  /// **'Add a lowercase letter'**
  String get authNeedLowercase;

  /// No description provided for @authNeedUppercase.
  ///
  /// In en, this message translates to:
  /// **'Add an uppercase letter'**
  String get authNeedUppercase;

  /// No description provided for @authNeedNumber.
  ///
  /// In en, this message translates to:
  /// **'Add a number'**
  String get authNeedNumber;

  /// No description provided for @authNeedSymbol.
  ///
  /// In en, this message translates to:
  /// **'Add a symbol'**
  String get authNeedSymbol;

  /// No description provided for @authNeedLength.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters'**
  String get authNeedLength;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Can\'t connect. Check your internet and try again.'**
  String get errorNetwork;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side. Please try again.'**
  String get errorServer;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have access. Try logging in again.'**
  String get errorUnauthorized;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find what you\'re looking for.'**
  String get errorNotFound;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait and try again.'**
  String get errorTooManyRequests;

  /// No description provided for @validationPasswordStrength.
  ///
  /// In en, this message translates to:
  /// **'Use upper and lower case letters, a number and a symbol.'**
  String get validationPasswordStrength;

  /// No description provided for @errorPhoneRejected.
  ///
  /// In en, this message translates to:
  /// **'This phone number is invalid or already used.'**
  String get errorPhoneRejected;

  /// No description provided for @errorEmailRejected.
  ///
  /// In en, this message translates to:
  /// **'This email is invalid or already used.'**
  String get errorEmailRejected;

  /// No description provided for @errorInvalidData.
  ///
  /// In en, this message translates to:
  /// **'Check the information you entered.'**
  String get errorInvalidData;

  /// No description provided for @errorAccountNotFound.
  ///
  /// In en, this message translates to:
  /// **'This account was not found.'**
  String get errorAccountNotFound;

  /// No description provided for @chooseOnMap.
  ///
  /// In en, this message translates to:
  /// **'Choose on map'**
  String get chooseOnMap;

  /// No description provided for @confirmAddress.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmAddress;

  /// No description provided for @addressLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get the address. Try again.'**
  String get addressLookupFailed;

  /// No description provided for @pinHint.
  ///
  /// In en, this message translates to:
  /// **'Move the map to put the pin on your address.'**
  String get pinHint;

  /// No description provided for @myLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get myLocation;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your location. Turn on GPS and allow location access.'**
  String get locationUnavailable;

  /// No description provided for @outsideDamascus.
  ///
  /// In en, this message translates to:
  /// **'You are outside Damascus.'**
  String get outsideDamascus;

  /// No description provided for @mapLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the map.'**
  String get mapLoadFailed;

  /// No description provided for @addressHelper.
  ///
  /// In en, this message translates to:
  /// **'pick you location from map and add details (bulding number floor etc.)'**
  String get addressHelper;

  /// No description provided for @bookFormAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add book'**
  String get bookFormAddTitle;

  /// No description provided for @bookFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit book'**
  String get bookFormEditTitle;

  /// No description provided for @bookFormCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get bookFormCover;

  /// No description provided for @bookFormCoverHint.
  ///
  /// In en, this message translates to:
  /// **'Optional image'**
  String get bookFormCoverHint;

  /// No description provided for @bookFormDetails.
  ///
  /// In en, this message translates to:
  /// **'Book details'**
  String get bookFormDetails;

  /// No description provided for @bookFormInfo.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get bookFormInfo;

  /// No description provided for @bookFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get bookFormTitle;

  /// No description provided for @bookFormDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get bookFormDescription;

  /// No description provided for @bookFormAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get bookFormAuthor;

  /// No description provided for @bookFormYear.
  ///
  /// In en, this message translates to:
  /// **'Publication year (optional)'**
  String get bookFormYear;

  /// No description provided for @bookFormTotal.
  ///
  /// In en, this message translates to:
  /// **'Total copies'**
  String get bookFormTotal;

  /// No description provided for @bookFormAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available copies'**
  String get bookFormAvailable;

  /// No description provided for @bookFormSelectAuthor.
  ///
  /// In en, this message translates to:
  /// **'Select author'**
  String get bookFormSelectAuthor;

  /// No description provided for @bookFormSelectGenre.
  ///
  /// In en, this message translates to:
  /// **'Select genre'**
  String get bookFormSelectGenre;

  /// No description provided for @bookFormSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get bookFormSearch;

  /// No description provided for @bookFormNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get bookFormNoResults;

  /// No description provided for @bookFormAddAuthor.
  ///
  /// In en, this message translates to:
  /// **'Add \"{name}\" as a new author'**
  String bookFormAddAuthor(String name);

  /// No description provided for @bookFormRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get bookFormRequired;

  /// No description provided for @bookFormInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get bookFormInvalidNumber;

  /// No description provided for @bookFormInvalidYear.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid year'**
  String get bookFormInvalidYear;

  /// No description provided for @bookFormAvailableMax.
  ///
  /// In en, this message translates to:
  /// **'Cannot be more than total copies'**
  String get bookFormAvailableMax;

  /// No description provided for @bookFormImageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The image is larger than 5 MB'**
  String get bookFormImageTooLarge;

  /// No description provided for @bookFormAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add book'**
  String get bookFormAddButton;

  /// No description provided for @bookFormSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get bookFormSaveChanges;

  /// No description provided for @bookFormDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get bookFormDelete;

  /// No description provided for @bookFormDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this book? This cannot be undone.'**
  String get bookFormDeleteConfirm;

  /// No description provided for @bookFormCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get bookFormCancel;

  /// No description provided for @bookFormSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get bookFormSaveFailed;

  /// No description provided for @bookFormSaved.
  ///
  /// In en, this message translates to:
  /// **'Book saved'**
  String get bookFormSaved;

  /// No description provided for @errorAlreadyReviewed.
  ///
  /// In en, this message translates to:
  /// **'You have already reviewed this book.'**
  String get errorAlreadyReviewed;

  /// No description provided for @reviewSubmittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Review submitted successfully'**
  String get reviewSubmittedSuccessfully;

  /// No description provided for @reviewCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts about this book...'**
  String get reviewCommentHint;

  /// No description provided for @yourComment.
  ///
  /// In en, this message translates to:
  /// **'Your comment (optional)'**
  String get yourComment;

  /// No description provided for @submitReview.
  ///
  /// In en, this message translates to:
  /// **' Submit review'**
  String get submitReview;

  /// No description provided for @howWouldYouRateThisBook.
  ///
  /// In en, this message translates to:
  /// **'How would you rate this book?'**
  String get howWouldYouRateThisBook;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello,'**
  String get homeGreeting;

  /// No description provided for @homeReturnSoon.
  ///
  /// In en, this message translates to:
  /// **'Return soon'**
  String get homeReturnSoon;

  /// No description provided for @homeReturnOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get homeReturnOverdue;

  /// No description provided for @homeDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Due today} =1{1 day left} other{{days} days left}}'**
  String homeDaysLeft(int days);

  /// No description provided for @homeOverdueBy.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Overdue by 1 day} other{Overdue by {days} days}}'**
  String homeOverdueBy(int days);

  /// No description provided for @homeGenres.
  ///
  /// In en, this message translates to:
  /// **'Browse by genre'**
  String get homeGenres;

  /// No description provided for @homeRecent.
  ///
  /// In en, this message translates to:
  /// **'Recently published'**
  String get homeRecent;

  /// No description provided for @homeTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top rated'**
  String get homeTopRated;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @yourReview.
  ///
  /// In en, this message translates to:
  /// **'Your review'**
  String get yourReview;

  /// No description provided for @reviewBy.
  ///
  /// In en, this message translates to:
  /// **'Review by {name}'**
  String reviewBy(String name);

  /// No description provided for @deleteReview.
  ///
  /// In en, this message translates to:
  /// **'Delete review'**
  String get deleteReview;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'delete'**
  String get delete;

  /// No description provided for @deleteReviewConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your review?'**
  String get deleteReviewConfirmTitle;

  /// No description provided for @deleteReviewConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Your review will be permanently deleted. This action cannot be undone.'**
  String get deleteReviewConfirmMessage;

  /// No description provided for @cancelReviewDelete.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelReviewDelete;

  /// No description provided for @deleteReviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the review. Please try again.'**
  String get deleteReviewFailed;

  /// No description provided for @emailAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in from the login screen.'**
  String get emailAlreadyExists;

  /// No description provided for @bookDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete book'**
  String get bookDeleteTitle;

  /// No description provided for @bookDeleteConfirmNamed.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"?'**
  String bookDeleteConfirmNamed(String title);

  /// No description provided for @bookDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the book.'**
  String get bookDeleteFailed;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// No description provided for @dashboardFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get dashboardFrom;

  /// No description provided for @dashboardTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get dashboardTo;

  /// No description provided for @dashboardNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get dashboardNow;

  /// No description provided for @dashboardUntilNow.
  ///
  /// In en, this message translates to:
  /// **'Until now'**
  String get dashboardUntilNow;

  /// No description provided for @dashboardLast7.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get dashboardLast7;

  /// No description provided for @dashboardLast30.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get dashboardLast30;

  /// No description provided for @dashboardThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get dashboardThisMonth;

  /// No description provided for @dashboardProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get dashboardProfit;

  /// No description provided for @dashboardEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated from borrowings'**
  String get dashboardEstimated;

  /// No description provided for @dashboardBorrowings.
  ///
  /// In en, this message translates to:
  /// **'Borrowings'**
  String get dashboardBorrowings;

  /// No description provided for @dashboardNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No borrowings in this period'**
  String get dashboardNoRecords;

  /// No description provided for @logInIdHint.
  ///
  /// In en, this message translates to:
  /// **'Phone number or email'**
  String get logInIdHint;

  /// No description provided for @deliveryStatus.
  ///
  /// In en, this message translates to:
  /// **'Delivery status'**
  String get deliveryStatus;

  /// No description provided for @cancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get cancelOrder;

  /// No description provided for @paymentStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paymentStatusPaid;

  /// No description provided for @paymentStatusUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get paymentStatusUnpaid;

  /// No description provided for @cancelOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel order?'**
  String get cancelOrderTitle;

  /// No description provided for @cancelOrderConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this order? This action cannot be undone.'**
  String get cancelOrderConfirmation;

  /// No description provided for @cancelOrderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel the order. Please try again.'**
  String get cancelOrderFailed;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @unread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get unread;

  /// No description provided for @read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications here'**
  String get noNotifications;

  /// No description provided for @notificationsError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load notifications. Please try again.'**
  String get notificationsError;

  /// No description provided for @noConversationsFound.
  ///
  /// In en, this message translates to:
  /// **'No conversations found'**
  String get noConversationsFound;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @failedToRefreshMessages.
  ///
  /// In en, this message translates to:
  /// **'Failed to refresh messages'**
  String get failedToRefreshMessages;

  /// No description provided for @startConversationWithSupport.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation with support'**
  String get startConversationWithSupport;

  /// No description provided for @writeMessage.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get writeMessage;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @supportUser.
  ///
  /// In en, this message translates to:
  /// **'User #{userId}'**
  String supportUser(String userId);

  /// No description provided for @supportConversation.
  ///
  /// In en, this message translates to:
  /// **'Conversation #{id} • {status}'**
  String supportConversation(int id, String status);

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @adminOrderApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get adminOrderApprove;

  /// No description provided for @adminOrderReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get adminOrderReject;

  /// No description provided for @adminOrderUser.
  ///
  /// In en, this message translates to:
  /// **'User #{id}'**
  String adminOrderUser(int id);

  /// No description provided for @adminOrdersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No orders here'**
  String get adminOrdersEmpty;

  /// No description provided for @adminOrderFailed.
  ///
  /// In en, this message translates to:
  /// **'The action failed. Please try again.'**
  String get adminOrderFailed;

  /// No description provided for @adminOrderApprovedMsg.
  ///
  /// In en, this message translates to:
  /// **'Order approved'**
  String get adminOrderApprovedMsg;

  /// No description provided for @adminOrderRejectedMsg.
  ///
  /// In en, this message translates to:
  /// **'Order rejected'**
  String get adminOrderRejectedMsg;

  /// No description provided for @adminOrderShip.
  ///
  /// In en, this message translates to:
  /// **'Ship'**
  String get adminOrderShip;

  /// No description provided for @adminOrderDeliver.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get adminOrderDeliver;

  /// No description provided for @adminOrderShippedMsg.
  ///
  /// In en, this message translates to:
  /// **'Order marked as shipped'**
  String get adminOrderShippedMsg;

  /// No description provided for @adminOrderDeliveredMsg.
  ///
  /// In en, this message translates to:
  /// **'Order marked as delivered'**
  String get adminOrderDeliveredMsg;

  /// No description provided for @adminDeliveryPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting to be prepared'**
  String get adminDeliveryPending;

  /// No description provided for @adminDeliveryPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get adminDeliveryPreparing;

  /// No description provided for @adminDeliveryShipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get adminDeliveryShipped;

  /// No description provided for @adminDeliveryDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get adminDeliveryDelivered;

  /// No description provided for @borrowReturn.
  ///
  /// In en, this message translates to:
  /// **'Return book'**
  String get borrowReturn;

  /// No description provided for @borrowReturnConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mark \"{title}\" as returned now?'**
  String borrowReturnConfirm(String title);

  /// No description provided for @borrowReturnedMsg.
  ///
  /// In en, this message translates to:
  /// **'Return request submitted'**
  String get borrowReturnedMsg;

  /// No description provided for @walletTopUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Top up wallet'**
  String get walletTopUpTitle;

  /// No description provided for @walletTopUpEntry.
  ///
  /// In en, this message translates to:
  /// **'Top up a user\'s wallet'**
  String get walletTopUpEntry;

  /// No description provided for @walletPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get walletPhone;

  /// No description provided for @walletPhoneConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm phone number'**
  String get walletPhoneConfirm;

  /// No description provided for @walletAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get walletAmount;

  /// No description provided for @walletContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get walletContinue;

  /// No description provided for @walletPhonesMismatch.
  ///
  /// In en, this message translates to:
  /// **'Phone numbers do not match'**
  String get walletPhonesMismatch;

  /// No description provided for @walletInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get walletInvalidPhone;

  /// No description provided for @walletInvalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount'**
  String get walletInvalidAmount;

  /// No description provided for @walletUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No user found with this phone number'**
  String get walletUserNotFound;

  /// No description provided for @walletConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Top up the wallet of {name} ({phone}) with {amount}?'**
  String walletConfirmMessage(String name, String phone, String amount);

  /// No description provided for @walletConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get walletConfirm;

  /// No description provided for @walletTopUpDone.
  ///
  /// In en, this message translates to:
  /// **'Wallet topped up'**
  String get walletTopUpDone;

  /// Due date label for a borrowed book or bill
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String billDue(String date);

  /// No description provided for @dashboardClosestDue.
  ///
  /// In en, this message translates to:
  /// **'Closest due'**
  String get dashboardClosestDue;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
