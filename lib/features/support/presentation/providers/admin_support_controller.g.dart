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
    required int super.argument,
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
        '($argument)';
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
    r'd696a015f03c8a2d4ff09a8aec3b6b151d6db171';

final class AdminSupportControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AdminSupportController,
          AsyncValue<AdminSupportState>,
          AdminSupportState,
          FutureOr<AdminSupportState>,
          int
        > {
  AdminSupportControllerFamily._()
    : super(
        retry: null,
        name: r'adminSupportControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminSupportControllerProvider call(int conversationId) =>
      AdminSupportControllerProvider._(argument: conversationId, from: this);

  @override
  String toString() => r'adminSupportControllerProvider';
}

abstract class _$AdminSupportController
    extends $AsyncNotifier<AdminSupportState> {
  late final _$args = ref.$arg as int;
  int get conversationId => _$args;

  FutureOr<AdminSupportState> build(int conversationId);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
