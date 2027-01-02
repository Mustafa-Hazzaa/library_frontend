// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_wallet_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(adminWalletRepository)
final adminWalletRepositoryProvider = AdminWalletRepositoryProvider._();

final class AdminWalletRepositoryProvider
    extends
        $FunctionalProvider<
          AdminWalletRepository,
          AdminWalletRepository,
          AdminWalletRepository
        >
    with $Provider<AdminWalletRepository> {
  AdminWalletRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminWalletRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminWalletRepositoryHash();

  @$internal
  @override
  $ProviderElement<AdminWalletRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AdminWalletRepository create(Ref ref) {
    return adminWalletRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminWalletRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminWalletRepository>(value),
    );
  }
}

String _$adminWalletRepositoryHash() =>
    r'920468b5cec23305f6beca1a15865e8983bdb992';
