// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DashboardRangeNotifier)
final dashboardRangeProvider = DashboardRangeNotifierProvider._();

final class DashboardRangeNotifierProvider
    extends $NotifierProvider<DashboardRangeNotifier, DashboardRange> {
  DashboardRangeNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardRangeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardRangeNotifierHash();

  @$internal
  @override
  DashboardRangeNotifier create() => DashboardRangeNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DashboardRange value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DashboardRange>(value),
    );
  }
}

String _$dashboardRangeNotifierHash() =>
    r'd8c7673f8b0bf8f9eb93c1a132442883c0e3eaf3';

abstract class _$DashboardRangeNotifier extends $Notifier<DashboardRange> {
  DashboardRange build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DashboardRange, DashboardRange>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DashboardRange, DashboardRange>,
              DashboardRange,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(BorrowingFilterNotifier)
final borrowingFilterProvider = BorrowingFilterNotifierProvider._();

final class BorrowingFilterNotifierProvider
    extends $NotifierProvider<BorrowingFilterNotifier, BorrowingFilter> {
  BorrowingFilterNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'borrowingFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$borrowingFilterNotifierHash();

  @$internal
  @override
  BorrowingFilterNotifier create() => BorrowingFilterNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BorrowingFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BorrowingFilter>(value),
    );
  }
}

String _$borrowingFilterNotifierHash() =>
    r'fbd5a66bbdf241d5f075e5535d03ad7692194656';

abstract class _$BorrowingFilterNotifier extends $Notifier<BorrowingFilter> {
  BorrowingFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BorrowingFilter, BorrowingFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BorrowingFilter, BorrowingFilter>,
              BorrowingFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(rangeBorrowings)
final rangeBorrowingsProvider = RangeBorrowingsProvider._();

final class RangeBorrowingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BorrowRecord>>,
          List<BorrowRecord>,
          FutureOr<List<BorrowRecord>>
        >
    with
        $FutureModifier<List<BorrowRecord>>,
        $FutureProvider<List<BorrowRecord>> {
  RangeBorrowingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rangeBorrowingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rangeBorrowingsHash();

  @$internal
  @override
  $FutureProviderElement<List<BorrowRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<BorrowRecord>> create(Ref ref) {
    return rangeBorrowings(ref);
  }
}

String _$rangeBorrowingsHash() => r'd75d9547e388350b0b1506a27ccacbe80cc038cd';

@ProviderFor(listBorrowings)
final listBorrowingsProvider = ListBorrowingsProvider._();

final class ListBorrowingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BorrowRecord>>,
          List<BorrowRecord>,
          FutureOr<List<BorrowRecord>>
        >
    with
        $FutureModifier<List<BorrowRecord>>,
        $FutureProvider<List<BorrowRecord>> {
  ListBorrowingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listBorrowingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listBorrowingsHash();

  @$internal
  @override
  $FutureProviderElement<List<BorrowRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<BorrowRecord>> create(Ref ref) {
    return listBorrowings(ref);
  }
}

String _$listBorrowingsHash() => r'aeaaadb01e50fda4d4fa7759858e2c0d5ce540bc';
