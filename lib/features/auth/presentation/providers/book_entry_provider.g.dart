// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_entry_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BookEntryNotifier)
final bookEntryProvider = BookEntryNotifierProvider._();

final class BookEntryNotifierProvider
    extends $NotifierProvider<BookEntryNotifier, BookEntryData?> {
  BookEntryNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bookEntryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bookEntryNotifierHash();

  @$internal
  @override
  BookEntryNotifier create() => BookEntryNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BookEntryData? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BookEntryData?>(value),
    );
  }
}

String _$bookEntryNotifierHash() => r'e8491f8a38a69f6c7f503d592740f805fa9cbe96';

abstract class _$BookEntryNotifier extends $Notifier<BookEntryData?> {
  BookEntryData? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BookEntryData?, BookEntryData?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BookEntryData?, BookEntryData?>,
              BookEntryData?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
