// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_recommendations_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(bookRecommendations)
final bookRecommendationsProvider = BookRecommendationsFamily._();

final class BookRecommendationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Book>>,
          List<Book>,
          FutureOr<List<Book>>
        >
    with $FutureModifier<List<Book>>, $FutureProvider<List<Book>> {
  BookRecommendationsProvider._({
    required BookRecommendationsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'bookRecommendationsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookRecommendationsHash();

  @override
  String toString() {
    return r'bookRecommendationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Book>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Book>> create(Ref ref) {
    final argument = this.argument as int;
    return bookRecommendations(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BookRecommendationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookRecommendationsHash() =>
    r'67e79dd500f7209d041ad279a616a0b19e4cfecb';

final class BookRecommendationsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Book>>, int> {
  BookRecommendationsFamily._()
    : super(
        retry: null,
        name: r'bookRecommendationsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BookRecommendationsProvider call(int bookId) =>
      BookRecommendationsProvider._(argument: bookId, from: this);

  @override
  String toString() => r'bookRecommendationsProvider';
}
