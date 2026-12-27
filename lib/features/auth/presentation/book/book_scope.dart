import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:library_frontend/features/auth/domain/entities/user.dart';

import '../../../../core/constants/enums.dart';

class BookNavigator {
  const BookNavigator({
    required this.goTo,
    required this.enterApp,
    required this.currentPage,
    required this.formReset,
    required this.arriving,
  });

  final void Function(BookPage page) goTo;

  final Future<void> Function(Rect spineRect, User user) enterApp;

  final ValueListenable<BookPage> currentPage;

  final ValueNotifier<int> formReset;

  /// A signed-in user waiting for the login page to play the animation.
  final ValueNotifier<User?> arriving;

  /// For pages with no shelf: turn to the login page, which then opens the
  /// app with its own book.
  void enterFromShelf(User user) {
    arriving.value = user;
    goTo(BookPage.login);
  }

  void resetForms() {
    formReset.value++;
  }
}

class BookScope extends InheritedWidget {
  const BookScope({
    super.key,
    required this.navigator,
    required super.child,
  });

  final BookNavigator navigator;

  static BookNavigator of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<BookScope>();
    assert(scope != null, 'No BookScope found above this widget');
    return scope!.navigator;
  }

  @override
  bool updateShouldNotify(BookScope oldWidget) =>
      navigator != oldWidget.navigator;
}