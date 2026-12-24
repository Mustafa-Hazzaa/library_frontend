import 'dart:ui';

import 'package:library_frontend/features/auth/domain/entities/auth_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/user.dart';

part 'book_entry_provider.g.dart';

class BookEntryData {
  const BookEntryData({
    required this.spine,
    required this.user,
  });

  final Rect spine;
  final User user;
}

@Riverpod(keepAlive: true)
class BookEntryNotifier extends _$BookEntryNotifier {
  @override
  BookEntryData? build() => null;

  void start(Rect spine, User user) {
    if (state != null) return; // already playing
    state = BookEntryData(spine: spine, user: user);
  }

  void finish() => state = null;
}
