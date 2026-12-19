import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/auth_session.dart';

part 'book_entry_provider.g.dart';

/// "A good log in happened: play the book animation, then open [session]".
class BookEntryData {
  const BookEntryData({required this.spine, required this.session});

  /// Where the book sits on the shelf (screen coordinates).
  final Rect spine;
  final AuthSession session;
}

@Riverpod(keepAlive: true)
class BookEntryNotifier extends _$BookEntryNotifier {
  @override
  BookEntryData? build() => null;

  void start(Rect spine, AuthSession session) {
    if (state != null) return; // already playing
    state = BookEntryData(spine: spine, session: session);
  }

  void finish() => state = null;
}
