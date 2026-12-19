import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../../../core/constants/enums.dart';
import 'package:library_frontend/features/auth/domain/entities/auth_session.dart';

/// What a page inside the book can ask the book to do.
class BookNavigator {
  const BookNavigator({
    required this.goTo,
    required this.enterApp,
    required this.currentPage,
  });

  /// Turn the pages until [BookPage] is showing.
  final void Function(BookPage page) goTo;

  /// Play "the book leaves the shelf and opens" and then open the session.
  /// [spineRect] is where the book sits on the shelf (global coordinates).
  /// The session is opened when the animation reaches the cover.
  final Future<void> Function(Rect spineRect, AuthSession session) enterApp;

  /// The page that is open right now (changes after a flip ends).
  final ValueListenable<BookPage> currentPage;
}

/// Lets any page find the BookNavigator with BookScope.of(context).
class BookScope extends InheritedWidget {
  const BookScope({super.key, required this.navigator, required super.child});

  final BookNavigator navigator;

  static BookNavigator of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<BookScope>();
    assert(scope != null, 'No BookScope found above this widget');
    return scope!.navigator;
  }

  @override
  bool updateShouldNotify(BookScope oldWidget) => navigator != oldWidget.navigator;
}
