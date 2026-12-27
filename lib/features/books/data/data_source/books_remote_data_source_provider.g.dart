// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'books_remote_data_source_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(booksRemoteDataSource)
final booksRemoteDataSourceProvider = BooksRemoteDataSourceProvider._();

final class BooksRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          BooksRemoteDataSource,
          BooksRemoteDataSource,
          BooksRemoteDataSource
        >
    with $Provider<BooksRemoteDataSource> {
  BooksRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'booksRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$booksRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<BooksRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BooksRemoteDataSource create(Ref ref) {
    return booksRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BooksRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BooksRemoteDataSource>(value),
    );
  }
}

String _$booksRemoteDataSourceHash() =>
    r'21d7a7130b6a081dbfb91e3735d90ca7257402ca';
