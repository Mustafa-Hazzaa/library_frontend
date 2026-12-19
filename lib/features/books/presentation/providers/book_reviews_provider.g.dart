// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_reviews_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(bookReviews)
final bookReviewsProvider = BookReviewsFamily._();

final class BookReviewsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Review>>,
          List<Review>,
          FutureOr<List<Review>>
        >
    with $FutureModifier<List<Review>>, $FutureProvider<List<Review>> {
  BookReviewsProvider._({
    required BookReviewsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'bookReviewsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookReviewsHash();

  @override
  String toString() {
    return r'bookReviewsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Review>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Review>> create(Ref ref) {
    final argument = this.argument as int;
    return bookReviews(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BookReviewsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookReviewsHash() => r'9ce20459f7fd5d28fab4eaa12b3000d40393dd83';

final class BookReviewsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Review>>, int> {
  BookReviewsFamily._()
    : super(
        retry: null,
        name: r'bookReviewsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BookReviewsProvider call(int bookId) =>
      BookReviewsProvider._(argument: bookId, from: this);

  @override
  String toString() => r'bookReviewsProvider';
}
