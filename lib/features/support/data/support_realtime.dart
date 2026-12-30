import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:laravel_reverb/laravel_reverb.dart';

import '../../../core/network/dio_provider.dart';
import 'models/support_message_model.dart';
import '../domain/entities/support_message.dart';

final reverbProvider = Provider<Reverb>((ref) {
  final dio = ref.watch(dioProvider);

  final reverb = Reverb(
    host: 'basement-doctrine-modes-main.trycloudflare.com',
    port: 443,
    appKey: 'eymmw6uuoomqljavbskk',
    useTls: true,
    authorizer: (channelName, socketId) async {
      final res = await dio.post(
        '/broadcasting/auth',
        data: {'channel_name': channelName, 'socket_id': socketId},
      );
      return ReverbAuth(auth: res.data['auth'] as String);
    },
    onError: (error, _) => debugPrint('Reverb: $error'),
  );

  reverb.connect();
  ref.onDispose(reverb.dispose);
  return reverb;
});

void listenToSupport(
  Ref ref,
  int userId,
  void Function(SupportMessage) onMessage,
) {
  final subscription = ref
      .read(reverbProvider)
      .private('support.$userId')
      .listen('.support.message.sent', (data) {
        onMessage(SupportMessageModel.fromJson(data).toEntity());
      });

  ref.onDispose(subscription.cancel);
}

List<SupportMessage> merge(List<SupportMessage> a, List<SupportMessage> b) {
  final byId = {
    for (final m in [...a, ...b]) m.id: m,
  };
  return byId.values.toList()..sort((x, y) => x.id.compareTo(y.id));
}
