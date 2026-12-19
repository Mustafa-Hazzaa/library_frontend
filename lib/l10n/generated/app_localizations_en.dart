// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Lubab';

  @override
  String get home => 'Home';

  @override
  String books(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'books',
      two: 'books',
      one: 'book',
      zero: 'books',
    );
    return '$_temp0';
  }

  @override
  String get booksTab => 'Books';

  @override
  String get orders => 'Orders';

  @override
  String get profile => 'Profile';

  @override
  String get searchBooksHint => 'Search by title, author or genre';

  @override
  String get filters => 'Filters';

  @override
  String get clearFilter => 'Clear filter';

  @override
  String get sortByLabel => 'Sort by';

  @override
  String get sortLatest => 'Latest';

  @override
  String get sortTitle => 'Title';

  @override
  String get sortAuthor => 'Author';

  @override
  String get sortAvailable => 'Available copies';

  @override
  String get sortGenre => 'Genre';

  @override
  String availableCopies(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count copies available',
      two: '2 copies available',
      one: '1 copy available',
      zero: 'Unavailable',
    );
    return '$_temp0';
  }

  @override
  String totalCopies(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count copies in total',
      two: '2 copies in total',
      one: '1 copy in total',
      zero: 'No copies in total',
    );
    return '$_temp0';
  }

  @override
  String get noBooksFound => 'No books found';

  @override
  String get loadingError => 'Couldn\'t load books. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageSectionTitle => 'Appearance & Language';

  @override
  String get languageLabel => 'App Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'Arabic';

  @override
  String get languageSystemDescription =>
      'Following your device language setting.';

  @override
  String languageActiveDescription(Object code) {
    return 'Selected language code: $code';
  }

  @override
  String get searchBooksOrAuthors => 'Search books or authors';

  @override
  String get favoritesOnly => 'Favorites only';

  @override
  String get minimumRating => 'Minimum rating';

  @override
  String get available => 'Available';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get apply => 'Apply';

  @override
  String get reset => 'Reset';

  @override
  String get any => 'Any';

  @override
  String get genre => 'Genre';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String writtenBy(String author) {
    return 'Written by $author';
  }

  @override
  String get overview => 'Overview';

  @override
  String get readMore => 'Read more';

  @override
  String get readLess => 'Read less';

  @override
  String get customerReviews => 'Customer Reviews';

  @override
  String get youMayAlsoLike => 'You May Also Like';

  @override
  String get billBookTitle => 'Bill Books';

  @override
  String get billFlipUp => 'Flip up';

  @override
  String get billStatusPending => 'Pending';

  @override
  String get billStatusCancelled => 'Cancelled';

  @override
  String get billStatusApproved => 'Approved';

  @override
  String get billStatusRejected => 'Rejected';

  @override
  String get billStatusFailed => 'Failed';

  @override
  String get billStatusCompleted => 'Completed';

  @override
  String get billStatusActive => 'Active';

  @override
  String get billUsername => 'Username';

  @override
  String get orderId => 'Order ID';

  @override
  String get orderDate => 'Order Date';

  @override
  String get address => 'Address';

  @override
  String get pricePerBookPerDay => 'Price / book / day';

  @override
  String get rentalDays => 'Rental days';

  @override
  String get orderItems => 'Order items';

  @override
  String days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      two: 'days',
      one: 'day',
      zero: 'days',
    );
    return '$_temp0';
  }

  @override
  String get stampPending => 'Pending';

  @override
  String get stampCancelled => 'Cancelled';

  @override
  String get stampApproved => 'Approved';

  @override
  String get stampRejected => 'Rejected';

  @override
  String get stampFailed => 'Failed';

  @override
  String get stampCompleted => 'Completed';

  @override
  String get stampActive => 'Active';

  @override
  String get total => 'total';

  @override
  String get totalAmount => 'Total Amount';

  @override
  String get orderStatus => 'Order status';

  @override
  String get bookStatus => 'Book status';

  @override
  String get all => 'All';

  @override
  String get itemPending => 'Pending';

  @override
  String get itemReturned => 'Returned';

  @override
  String get itemOverdue => 'Overdue';

  @override
  String get itemBorrowed => 'Borrowed';

  @override
  String get thanks => 'Thank you for choosing Lubab';

  @override
  String get reviewsTitle => 'Reviews';

  @override
  String get couldNotLoadReviews => 'Couldn\'t load reviews.';

  @override
  String get noReviewsYet => 'No reviews yet.';

  @override
  String get reviewFormComingSoon => 'Review form coming soon.';

  @override
  String get writeReview => 'Write a Review';

  @override
  String get seeAll => 'See all';

  @override
  String reviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
      zero: 'No reviews',
    );
    return '$_temp0';
  }

  @override
  String get profilePhone => 'Phone';

  @override
  String get profileBirthDate => 'Birth date';

  @override
  String get profileNotSet => 'Not set';

  @override
  String get favoriteBooks => 'Favorite books';

  @override
  String get lubabPayBalance => 'Lubab pay balance';

  @override
  String get chooseAvatar => 'Choose your avatar';

  @override
  String get save => 'Save';

  @override
  String get chooseAvatarTitle => 'Choose your avatar';
}
