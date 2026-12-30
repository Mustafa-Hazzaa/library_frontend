// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_conversations_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AdminConversations)
final adminConversationsProvider = AdminConversationsProvider._();

final class AdminConversationsProvider
    extends
        $AsyncNotifierProvider<AdminConversations, List<SupportConversation>> {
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
  AdminConversations create() => AdminConversations();
}

String _$adminConversationsHash() =>
    r'29275dfc3147ed204870ae90cd1551a1ba0210bb';

abstract class _$AdminConversations
    extends $AsyncNotifier<List<SupportConversation>> {
  FutureOr<List<SupportConversation>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<SupportConversation>>,
              List<SupportConversation>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<SupportConversation>>,
                List<SupportConversation>
              >,
              AsyncValue<List<SupportConversation>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
