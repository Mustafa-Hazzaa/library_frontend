// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_conversations_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(adminConversations)
final adminConversationsProvider = AdminConversationsProvider._();

final class AdminConversationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SupportConversation>>,
          List<SupportConversation>,
          FutureOr<List<SupportConversation>>
        >
    with
        $FutureModifier<List<SupportConversation>>,
        $FutureProvider<List<SupportConversation>> {
  AdminConversationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminConversationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminConversationsHash();

  @$internal
  @override
  $FutureProviderElement<List<SupportConversation>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SupportConversation>> create(Ref ref) {
    return adminConversations(ref);
  }
}

String _$adminConversationsHash() =>
    r'e04e68518b474e41dea3d8fb9e8be2ddd9226b26';
