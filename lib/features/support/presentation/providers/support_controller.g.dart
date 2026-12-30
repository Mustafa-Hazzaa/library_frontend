// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SupportController)
final supportControllerProvider = SupportControllerProvider._();

final class SupportControllerProvider
    extends $AsyncNotifierProvider<SupportController, SupportState> {
  SupportControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'supportControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$supportControllerHash();

  @$internal
  @override
  SupportController create() => SupportController();
}

String _$supportControllerHash() => r'd058ecc27c3c8a755b4db35d3b3a724e77ba4f57';

abstract class _$SupportController extends $AsyncNotifier<SupportState> {
  FutureOr<SupportState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SupportState>, SupportState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SupportState>, SupportState>,
              AsyncValue<SupportState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
