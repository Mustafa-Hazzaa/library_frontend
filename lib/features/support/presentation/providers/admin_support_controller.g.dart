// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_support_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AdminSupportController)
final adminSupportControllerProvider = AdminSupportControllerFamily._();

final class AdminSupportControllerProvider
    extends $AsyncNotifierProvider<AdminSupportController, AdminSupportState> {
  AdminSupportControllerProvider._({
    required AdminSupportControllerFamily super.from,
    required (int, int) super.argument,
  }) : super(
         retry: null,
         name: r'adminSupportControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminSupportControllerHash();

  @override
  String toString() {
    return r'adminSupportControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  AdminSupportController create() => AdminSupportController();

  @override
  bool operator ==(Object other) {
    return other is AdminSupportControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminSupportControllerHash() =>
    r'490383d4eeeff2f6b9e9882b3da2bb8a68811911';

final class AdminSupportControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AdminSupportController,
          AsyncValue<AdminSupportState>,
          AdminSupportState,
          FutureOr<AdminSupportState>,
          (int, int)
        > {
  AdminSupportControllerFamily._()
    : super(
        retry: null,
        name: r'adminSupportControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminSupportControllerProvider call(int conversationId, int userId) =>
      AdminSupportControllerProvider._(
        argument: (conversationId, userId),
        from: this,
      );

  @override
  String toString() => r'adminSupportControllerProvider';
}

abstract class _$AdminSupportController
    extends $AsyncNotifier<AdminSupportState> {
  late final _$args = ref.$arg as (int, int);
  int get conversationId => _$args.$1;
  int get userId => _$args.$2;

  FutureOr<AdminSupportState> build(int conversationId, int userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AdminSupportState>, AdminSupportState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AdminSupportState>, AdminSupportState>,
              AsyncValue<AdminSupportState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}
