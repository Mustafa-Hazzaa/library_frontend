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
  String get languageArabic => 'العربية';

  @override
  String get languageSystemDescription => 'Following your device language setting.';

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
  String get total => 'Total';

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

  @override
  String get noOrdersFound => 'No orders were found';

  @override
  String get timeToRead => 'It\'s time to read!';

  @override
  String get book => 'Books';

  @override
  String get authBrandName => 'Lubab';

  @override
  String get authBrandTagline => 'Your library, in your pocket';

  @override
  String get authCoverSubtitle => 'LIBRARY';

  @override
  String get authCoverTap => 'Tap to open';

  @override
  String get authCoverSemantics => 'Open the book';

  @override
  String get authBack => 'Back';

  @override
  String get authWelcomeBack => 'Welcome back.';

  @override
  String get authWelcomeBackSub => 'Pick up where you left off.';

  @override
  String get authIdLabel => 'Identifier';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authPasswordHint => 'Your password';

  @override
  String get authPasswordHint8 => 'At least 8 characters';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authOpenShelf => 'Open my shelf';

  @override
  String get authOrContinueWith => 'or continue with';

  @override
  String get authCardScan => 'Card';

  @override
  String get authScannerSoon => 'Card scanner coming soon';

  @override
  String get authNewHere => 'New here?';

  @override
  String get authCreateAccount => 'Create an account';

  @override
  String get authGetCardTitle => 'Get your library card.';

  @override
  String get authFullNameLabel => 'Full name';

  @override
  String get authFullNameHint => 'Your full name';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authJoiningAs => 'I\'m joining as';

  @override
  String get authMemberStudent => 'Student';

  @override
  String get authMemberStaff => 'Staff';

  @override
  String get authMemberGuest => 'Guest';

  @override
  String get authGetCardButton => 'Get my library card';

  @override
  String get authOrSignUpWith => 'or sign up with';

  @override
  String get authAlreadyMember => 'Already a member?';

  @override
  String get authLogIn => 'Log in';

  @override
  String get authCardHeader => 'LIBRARY CARD';

  @override
  String get authCardNamePlaceholder => 'Your name here';

  @override
  String get authCardSince => 'Member since today';

  @override
  String get authForgotTitle => 'Lost your place?';

  @override
  String get authForgotSub => 'Enter your phone number and we\'ll send you a code to get back in.';

  @override
  String get authSendReset => 'Send code';

  @override
  String get authRememberedIt => 'Remembered it?';

  @override
  String get authBackToLogin => 'Back to log in';

  @override
  String get authTapPlane => 'TAP THE PLANE';

  @override
  String get authPlaneSemantics => 'Toss the paper plane';

  @override
  String get authCodeTitle => 'Check your messages.';

  @override
  String authCodeSub(String phoneNumber) {
    return 'We sent a 6-digit code to your phone number $phoneNumber. Enter it below.';
  }

  @override
  String get authVerify => 'Verify code';

  @override
  String get authDidntGet => 'Did not get it?';

  @override
  String get authResend => 'Resend code';

  @override
  String get authTapMailbox => 'TAP THE MAILBOX';

  @override
  String get authMailboxSemantics => 'Open the mailbox';

  @override
  String get authNewPassTitle => 'Write a new chapter.';

  @override
  String get authNewPassSub => 'Choose a password you have not used before.';

  @override
  String get authNewPasswordLabel => 'New password';

  @override
  String get authConfirmLabel => 'Confirm password';

  @override
  String get authConfirmHint => 'Type it again';

  @override
  String get authSavePassword => 'Save password';

  @override
  String get authNewChapterTag => 'NEW CHAPTER';

  @override
  String get authStrength0 => 'Start typing your new password.';

  @override
  String get authStrength1 => 'Weak. Make it longer.';

  @override
  String get authStrength2 => 'Getting there. Mix upper and lower case.';

  @override
  String get authStrength3 => 'Strong. Add a symbol to make it perfect.';

  @override
  String get authStrength4 => 'Perfect.';

  @override
  String get authDoneTitle => 'You are all set.';

  @override
  String get authDoneSub => 'Your shelf is waiting. Log in to pick up where you left off.';

  @override
  String get authShelfReady => 'YOUR SHELF IS READY';

  @override
  String get authErrorInvalidCredentials => 'Check your phone number and password.';

  @override
  String get authErrorEnterName => 'Please enter your name.';

  @override
  String get authErrorInvalidEmail => 'Enter a valid email.';

  @override
  String get authErrorWeakPassword => 'Password needs at least 8 characters.';

  @override
  String get authErrorEnterDigits => 'Enter all 6 digits.';

  @override
  String get authErrorMismatch => 'The two passwords do not match.';

  @override
  String get authErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String ratingOutOfFive(String rating) {
    return 'Rating $rating out of 5 stars';
  }

  @override
  String get cart => 'Cart';

  @override
  String get emptyCartMessage => 'No books in your cart yet, start adding some';

  @override
  String get select => 'Select';

  @override
  String get cancel => 'Cancel';

  @override
  String selectAll(int count) {
    return 'Select all ($count)';
  }

  @override
  String get bookRemoved => 'Book removed';

  @override
  String get undo => 'Undo';

  @override
  String orderSelected(int count) {
    return 'Order selected ($count)';
  }

  @override
  String get orderFailedMessage => 'Could not send the order, try again';

  @override
  String get orderSentMessage => 'Order sent, waiting for approval';

  @override
  String get view => 'View';

  @override
  String get unavailableMessage => 'This book is not available right now';

  @override
  String get thereMessage => 'Already in your cart';

  @override
  String get addedMessage => 'Added to cart';

  @override
  String get orderNow => 'Order Now';

  @override
  String price(String price) {
    return 'Price $price';
  }

  @override
  String get orderConfirm => 'Confirm your order';

  @override
  String get daysChoosing => 'Choose how many days you want to keep each book. ';

  @override
  String get aboutTheDays => 'The days start counting when you receive it. ';

  @override
  String get location => 'Location';

  @override
  String get paymentMethod => 'Payment method';

  @override
  String get cash => 'Cash';

  @override
  String get lubabPay => 'Lubab Pay';

  @override
  String get beforeBalanceCheck => 'Your wallet balance is checked in the next step.';

  @override
  String confirmingBorrow(int count) {
    return 'Confirm borrow ($count)';
  }

  @override
  String get balanceReadingError => 'We could not read your balance. Try again.';

  @override
  String get ok => 'OK';

  @override
  String get payLubab => 'Pay with Lubab Pay?';

  @override
  String get balance => 'Your balance';

  @override
  String get orderTotal => 'Order total';

  @override
  String get afterPay => 'Balance after paying';

  @override
  String get pay => 'Pay';

  @override
  String get imbalance => 'Not enough balance';

  @override
  String get need => 'You need';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get authConfirmPasswordLabel => 'Confirm password';

  @override
  String get authConfirmPasswordHint => 'Enter your password again';

  @override
  String get authPhoneNumberLabel => 'Phone number';

  @override
  String get enterYourAddress => 'Enter your address';

  @override
  String get birthDate => 'Birth date';

  @override
  String get birthDateIsRequired => 'Birth date is required';

  @override
  String get nameOnlyLetters => 'Name must contain only letters';

  @override
  String get invalidPhoneNumber => 'Phone number must start with 09 and contain 10 digits';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get authBirthDateHint => 'Select your birth date';

  @override
  String get authWrongNumber => 'Wrong number?';

  @override
  String get authCodeSubPrefix => 'We sent a verification code to ';

  @override
  String get missingPhoneNumber => 'Please provide your phone number to receive the verification code.';

  @override
  String get authCompleteTitle => 'Complete your profile';

  @override
  String get authCompleteSub => 'Fill in the required information to complete your profile.';

  @override
  String get authCompleteButton => 'Complete profile';

  @override
  String get validationRequired => 'This field is required';

  @override
  String get validationNameLetters => 'Name must contain only letters';

  @override
  String get validationEmail => 'Enter a valid email address';

  @override
  String get validationPhone => 'Enter a 10-digit phone number starting with 09';

  @override
  String get validationPasswordMismatch => 'Passwords do not match';

  @override
  String get validationBirthDate => 'Birth date is required';

  @override
  String validationMaxLength(int length) {
    return 'Maximum $length characters';
  }

  @override
  String validationMinLength(int length) {
    return 'Minimum $length characters';
  }

  @override
  String get wrongCode => 'Invalid or expired code.';

  @override
  String get codeExpired => 'The code has expired. Request a new one.';

  @override
  String get authErrorWrongCode => 'The code you entered is incorrect. Please try again.';

  @override
  String get authErrorCodeExpired => 'The code has expired. Please request a new one.';

  @override
  String get authInvalidBirthDate => 'Invalid birth date';

  @override
  String get authNeedLowercase => 'Add a lowercase letter';

  @override
  String get authNeedUppercase => 'Add an uppercase letter';

  @override
  String get authNeedNumber => 'Add a number';

  @override
  String get authNeedSymbol => 'Add a symbol';

  @override
  String get authNeedLength => 'Use at least 8 characters';

  @override
  String get errorNetwork => 'Can\'t connect. Check your internet and try again.';

  @override
  String get errorServer => 'Something went wrong on our side. Please try again.';

  @override
  String get errorUnauthorized => 'You don\'t have access. Try logging in again.';

  @override
  String get errorNotFound => 'We couldn\'t find what you\'re looking for.';

  @override
  String get errorTooManyRequests => 'Too many attempts. Please wait and try again.';

  @override
  String get validationPasswordStrength => 'Use upper and lower case letters, a number and a symbol.';

  @override
  String get errorPhoneRejected => 'This phone number is invalid or already used.';

  @override
  String get errorEmailRejected => 'This email is invalid or already used.';

  @override
  String get errorInvalidData => 'Check the information you entered.';

  @override
  String get errorAccountNotFound => 'This account was not found.';

  @override
  String get chooseOnMap => 'Choose on map';

  @override
  String get confirmAddress => 'Confirm';

  @override
  String get addressLookupFailed => 'Couldn\'t get the address. Try again.';

  @override
  String get pinHint => 'Move the map to put the pin on your address.';

  @override
  String get myLocation => 'My location';

  @override
  String get locationUnavailable => 'Couldn\'t get your location. Turn on GPS and allow location access.';

  @override
  String get outsideDamascus => 'You are outside Damascus.';

  @override
  String get mapLoadFailed => 'Couldn\'t load the map.';

  @override
  String get addressHelper => 'pick you location from map and add details (bulding number floor etc.)';

  @override
  String get bookFormAddTitle => 'Add book';

  @override
  String get bookFormEditTitle => 'Edit book';

  @override
  String get bookFormCover => 'Cover';

  @override
  String get bookFormCoverHint => 'Optional image';

  @override
  String get bookFormDetails => 'Book details';

  @override
  String get bookFormInfo => 'Information';

  @override
  String get bookFormTitle => 'Title';

  @override
  String get bookFormDescription => 'Description';

  @override
  String get bookFormAuthor => 'Author';

  @override
  String get bookFormYear => 'Publication year (optional)';

  @override
  String get bookFormTotal => 'Total copies';

  @override
  String get bookFormAvailable => 'Available copies';

  @override
  String get bookFormSelectAuthor => 'Select author';

  @override
  String get bookFormSelectGenre => 'Select genre';

  @override
  String get bookFormSearch => 'Search';

  @override
  String get bookFormNoResults => 'No results';

  @override
  String bookFormAddAuthor(String name) {
    return 'Add \"$name\" as a new author';
  }

  @override
  String get bookFormRequired => 'This field is required';

  @override
  String get bookFormInvalidNumber => 'Enter a valid number';

  @override
  String get bookFormInvalidYear => 'Enter a valid year';

  @override
  String get bookFormAvailableMax => 'Cannot be more than total copies';

  @override
  String get bookFormImageTooLarge => 'The image is larger than 5 MB';

  @override
  String get bookFormAddButton => 'Add book';

  @override
  String get bookFormSaveChanges => 'Save changes';

  @override
  String get bookFormDelete => 'Delete';

  @override
  String get bookFormDeleteConfirm => 'Delete this book? This cannot be undone.';

  @override
  String get bookFormCancel => 'Cancel';

  @override
  String get bookFormSaveFailed => 'Something went wrong. Please try again.';

  @override
  String get bookFormSaved => 'Book saved';

  @override
  String get errorAlreadyReviewed => 'You have already reviewed this book.';

  @override
  String get reviewSubmittedSuccessfully => 'Review submitted successfully';

  @override
  String get reviewCommentHint => 'Share your thoughts about this book...';

  @override
  String get yourComment => 'Your comment (optional)';

  @override
  String get submitReview => ' Submit review';

  @override
  String get howWouldYouRateThisBook => 'How would you rate this book?';

  @override
  String get homeGreeting => 'Hello,';

  @override
  String get homeReturnSoon => 'Return soon';

  @override
  String get homeReturnOverdue => 'Overdue';

  @override
  String homeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
      zero: 'Due today',
    );
    return '$_temp0';
  }

  @override
  String homeOverdueBy(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Overdue by $days days',
      one: 'Overdue by 1 day',
    );
    return '$_temp0';
  }

  @override
  String get homeGenres => 'Browse by genre';

  @override
  String get homeRecent => 'Recently published';

  @override
  String get homeTopRated => 'Top rated';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get yourReview => 'Your review';

  @override
  String reviewBy(String name) {
    return 'Review by $name';
  }

  @override
  String get deleteReview => 'Delete review';

  @override
  String get delete => 'delete';

  @override
  String get deleteReviewConfirmTitle => 'Delete your review?';

  @override
  String get deleteReviewConfirmMessage => 'Your review will be permanently deleted. This action cannot be undone.';

  @override
  String get cancelReviewDelete => 'Cancel';

  @override
  String get deleteReviewFailed => 'Could not delete the review. Please try again.';

  @override
  String get emailAlreadyExists => 'Already have an account? Log in from the login screen.';

  @override
  String get bookDeleteTitle => 'Delete book';

  @override
  String bookDeleteConfirmNamed(String title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String get bookDeleteFailed => 'Could not delete the book.';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardFrom => 'From';

  @override
  String get dashboardTo => 'To';

  @override
  String get dashboardNow => 'Now';

  @override
  String get dashboardUntilNow => 'Until now';

  @override
  String get dashboardLast7 => '7 days';

  @override
  String get dashboardLast30 => '30 days';

  @override
  String get dashboardThisMonth => 'This month';

  @override
  String get dashboardProfit => 'Profit';

  @override
  String get dashboardEstimated => 'Estimated from borrowings';

  @override
  String get dashboardBorrowings => 'Borrowings';

  @override
  String get dashboardNoRecords => 'No borrowings in this period';

  @override
  String get logInIdHint => 'Phone number or email';

  @override
  String get deliveryStatus => 'Delivery status';

  @override
  String get cancelOrder => 'Cancel order';

  @override
  String get paymentStatusPaid => 'Paid';

  @override
  String get paymentStatusUnpaid => 'Unpaid';

  @override
  String get cancelOrderTitle => 'Cancel order?';

  @override
  String get cancelOrderConfirmation => 'Are you sure you want to cancel this order? This action cannot be undone.';

  @override
  String get cancelOrderFailed => 'Could not cancel the order. Please try again.';

  @override
  String get goBack => 'Go back';

  @override
  String get notifications => 'Notifications';

  @override
  String get unread => 'Unread';

  @override
  String get read => 'Read';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get noNotifications => 'No notifications here';

  @override
  String get notificationsError => 'Couldn\'t load notifications. Please try again.';

  @override
  String get noConversationsFound => 'No conversations found';

  @override
  String get support => 'Support';

  @override
  String get failedToRefreshMessages => 'Failed to refresh messages';

  @override
  String get startConversationWithSupport => 'Start a conversation with support';

  @override
  String get writeMessage => 'Write a message...';

  @override
  String get send => 'Send';

  @override
  String supportUser(String userId) {
    return 'User #$userId';
  }

  @override
  String supportConversation(int id, String status) {
    return 'Conversation #$id • $status';
  }

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get adminOrderApprove => 'Approve';

  @override
  String get adminOrderReject => 'Reject';

  @override
  String adminOrderUser(int id) {
    return 'User #$id';
  }

  @override
  String get adminOrdersEmpty => 'No orders here';

  @override
  String get adminOrderFailed => 'The action failed. Please try again.';

  @override
  String get adminOrderApprovedMsg => 'Order approved';

  @override
  String get adminOrderRejectedMsg => 'Order rejected';

  @override
  String get adminOrderShip => 'Ship';

  @override
  String get adminOrderDeliver => 'Delivered';

  @override
  String get adminOrderShippedMsg => 'Order marked as shipped';

  @override
  String get adminOrderDeliveredMsg => 'Order marked as delivered';

  @override
  String get adminDeliveryPending => 'Waiting to be prepared';

  @override
  String get adminDeliveryPreparing => 'Preparing';

  @override
  String get adminDeliveryShipped => 'Shipped';

  @override
  String get adminDeliveryDelivered => 'Delivered';

  @override
  String get borrowReturn => 'Return book';

  @override
  String borrowReturnConfirm(String title) {
    return 'Mark \"$title\" as returned now?';
  }

  @override
  String get borrowReturnedMsg => 'Return request submitted';

  @override
  String get walletTopUpTitle => 'Top up wallet';

  @override
  String get walletTopUpEntry => 'Top up a user\'s wallet';

  @override
  String get walletPhone => 'Phone number';

  @override
  String get walletPhoneConfirm => 'Confirm phone number';

  @override
  String get walletAmount => 'Amount';

  @override
  String get walletContinue => 'Continue';

  @override
  String get walletPhonesMismatch => 'Phone numbers do not match';

  @override
  String get walletInvalidPhone => 'Enter a valid phone number';

  @override
  String get walletInvalidAmount => 'Enter a valid amount';

  @override
  String get walletUserNotFound => 'No user found with this phone number';

  @override
  String walletConfirmMessage(String name, String phone, String amount) {
    return 'Top up the wallet of $name ($phone) with $amount?';
  }

  @override
  String get walletConfirm => 'Confirm';

  @override
  String get walletTopUpDone => 'Wallet topped up';

  @override
  String billDue(String date) {
    return 'Due $date';
  }

  @override
  String get dashboardClosestDue => 'Closest due';
}
