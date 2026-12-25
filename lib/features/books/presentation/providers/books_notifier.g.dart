// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'books_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BooksNotifier)
final booksProvider = BooksNotifierProvider._();

final class BooksNotifierProvider
    extends $NotifierProvider<BooksNotifier, BooksState> {
  BooksNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'booksProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$booksNotifierHash();

  @$internal
  @override
  BooksNotifier create() => BooksNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BooksState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BooksState>(value),
    );
  }
}

String _$booksNotifierHash() => r'a0f0ae0b0c81cd344067d9ac82f43c8cf6add584';

abstract class _$BooksNotifier extends $Notifier<BooksState> {
  BooksState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BooksState, BooksState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BooksState, BooksState>,
              BooksState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
