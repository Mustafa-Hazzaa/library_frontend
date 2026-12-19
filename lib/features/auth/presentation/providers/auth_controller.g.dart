// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Runs the requests of the auth book. State = "is a request running?".
/// It does NOT open the session: the book animation does that (see
/// BookEnterOverlay) by calling AuthNotifier.startSession.

@ProviderFor(AuthController)
final authControllerProvider = AuthControllerProvider._();

/// Runs the requests of the auth book. State = "is a request running?".
/// It does NOT open the session: the book animation does that (see
/// BookEnterOverlay) by calling AuthNotifier.startSession.
final class AuthControllerProvider
    extends $NotifierProvider<AuthController, bool> {
  /// Runs the requests of the auth book. State = "is a request running?".
  /// It does NOT open the session: the book animation does that (see
  /// BookEnterOverlay) by calling AuthNotifier.startSession.
  AuthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authControllerHash();

  @$internal
  @override
  AuthController create() => AuthController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$authControllerHash() => r'f697d485c058a18a346ffe60ccef9570f694edf2';

/// Runs the requests of the auth book. State = "is a request running?".
/// It does NOT open the session: the book animation does that (see
/// BookEnterOverlay) by calling AuthNotifier.startSession.

abstract class _$AuthController extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
