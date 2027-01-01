// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_orders_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AdminOrderTabNotifier)
final adminOrderTabProvider = AdminOrderTabNotifierProvider._();

final class AdminOrderTabNotifierProvider
    extends $NotifierProvider<AdminOrderTabNotifier, AdminOrderTab> {
  AdminOrderTabNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminOrderTabProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminOrderTabNotifierHash();

  @$internal
  @override
  AdminOrderTabNotifier create() => AdminOrderTabNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminOrderTab value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminOrderTab>(value),
    );
  }
}

String _$adminOrderTabNotifierHash() =>
    r'ef170d09425b9a2531b4dde9ef729f56d337890b';

abstract class _$AdminOrderTabNotifier extends $Notifier<AdminOrderTab> {
  AdminOrderTab build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AdminOrderTab, AdminOrderTab>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AdminOrderTab, AdminOrderTab>,
              AdminOrderTab,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(adminOrders)
final adminOrdersProvider = AdminOrdersFamily._();

final class AdminOrdersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AdminOrder>>,
          List<AdminOrder>,
          FutureOr<List<AdminOrder>>
        >
    with $FutureModifier<List<AdminOrder>>, $FutureProvider<List<AdminOrder>> {
  AdminOrdersProvider._({
    required AdminOrdersFamily super.from,
    required AdminOrderTab super.argument,
  }) : super(
         retry: null,
         name: r'adminOrdersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminOrdersHash();

  @override
  String toString() {
    return r'adminOrdersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<AdminOrder>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AdminOrder>> create(Ref ref) {
    final argument = this.argument as AdminOrderTab;
    return adminOrders(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminOrdersProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminOrdersHash() => r'19994d94507aff9ccc27f3bf0d2291992ee00f0f';

final class AdminOrdersFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<AdminOrder>>, AdminOrderTab> {
  AdminOrdersFamily._()
    : super(
        retry: null,
        name: r'adminOrdersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminOrdersProvider call(AdminOrderTab tab) =>
      AdminOrdersProvider._(argument: tab, from: this);

  @override
  String toString() => r'adminOrdersProvider';
}
