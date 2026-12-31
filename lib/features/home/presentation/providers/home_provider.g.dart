// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(homeBooks)
final homeBooksProvider = HomeBooksProvider._();

final class HomeBooksProvider
    extends
        $FunctionalProvider<
          AsyncValue<HomeBooks>,
          HomeBooks,
          FutureOr<HomeBooks>
        >
    with $FutureModifier<HomeBooks>, $FutureProvider<HomeBooks> {
  HomeBooksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeBooksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeBooksHash();

  @$internal
  @override
  $FutureProviderElement<HomeBooks> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<HomeBooks> create(Ref ref) {
    return homeBooks(ref);
  }
}

String _$homeBooksHash() => r'a5241d58cb4aab86327aa1a399d2d13cf93b72a7';

@ProviderFor(returnReminder)
final returnReminderProvider = ReturnReminderProvider._();

final class ReturnReminderProvider
    extends
        $FunctionalProvider<
          AsyncValue<ReturnReminder?>,
          ReturnReminder?,
          FutureOr<ReturnReminder?>
        >
    with $FutureModifier<ReturnReminder?>, $FutureProvider<ReturnReminder?> {
  ReturnReminderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'returnReminderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$returnReminderHash();

  @$internal
  @override
  $FutureProviderElement<ReturnReminder?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ReturnReminder?> create(Ref ref) {
    return returnReminder(ref);
  }
}

String _$returnReminderHash() => r'b52eff09e675ee1a0c2fc8ed25bee6797e83130d';
