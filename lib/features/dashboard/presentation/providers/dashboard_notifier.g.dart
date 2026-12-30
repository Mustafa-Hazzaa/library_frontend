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

String _$rangeBorrowingsHash() => r'448bdaf918a91f59b1d9575d7969f92f20b4247a';
