// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_orders_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(adminOrdersRemoteDataSource)
final adminOrdersRemoteDataSourceProvider =
    AdminOrdersRemoteDataSourceProvider._();

final class AdminOrdersRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AdminOrdersRemoteDataSource,
          AdminOrdersRemoteDataSource,
          AdminOrdersRemoteDataSource
        >
    with $Provider<AdminOrdersRemoteDataSource> {
  AdminOrdersRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminOrdersRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminOrdersRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AdminOrdersRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminOrdersRemoteDataSource create(Ref ref) {
    return adminOrdersRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminOrdersRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminOrdersRemoteDataSource>(value),
    );
  }
}

String _$adminOrdersRemoteDataSourceHash() =>
    r'a0c6b52eb596e77eb966b4ace10b5928c7b96b34';

@ProviderFor(adminOrdersRepository)
final adminOrdersRepositoryProvider = AdminOrdersRepositoryProvider._();

final class AdminOrdersRepositoryProvider
    extends
        $FunctionalProvider<
          AdminOrdersRepository,
          AdminOrdersRepository,
          AdminOrdersRepository
        >
    with $Provider<AdminOrdersRepository> {
  AdminOrdersRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminOrdersRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminOrdersRepositoryHash();

  @$internal
  @override
  $ProviderElement<AdminOrdersRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminOrdersRepository create(Ref ref) {
    return adminOrdersRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminOrdersRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminOrdersRepository>(value),
    );
  }
}

String _$adminOrdersRepositoryHash() =>
    r'5f9dbf80a9b40f6c6c46e40464f06c2468804a66';
