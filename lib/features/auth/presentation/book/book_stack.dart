import 'package:library_frontend/features/auth/domain/entities/user.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/book/page_feedback.dart';
import 'package:material_ui/material_ui.dart';
import 'package:page_turn_animation/page_turn_animation.dart';

import '../../../../core/constants/enums.dart';

class BookStack extends StatefulWidget {
  const BookStack({
    super.key,
    required this.pageBuilder,
    required this.onEnterApp,
    this.initialPage = BookPage.cover,
  });

  final Widget Function(BookPage page) pageBuilder;

  final Future<void> Function(Rect spineRect, User user) onEnterApp;

  final BookPage initialPage;

  @override
  State<BookStack> createState() => _BookStackState();
}

class _BookStackState extends State<BookStack> {
  final _formReset = ValueNotifier<int>(0);
  final _arriving = ValueNotifier<User?>(null);
  static const Duration _duration = Duration(milliseconds: 800);

  late final PageTurnController _controller = PageTurnController(
    initialPage: widget.initialPage.index,
  );

  late final ValueNotifier<BookPage> _page = ValueNotifier(widget.initialPage);

  late final BookNavigator _navigator = BookNavigator(
    goTo: goTo,
    enterApp: (rect, user) => widget.onEnterApp(rect, user),
    currentPage: _page,
    formReset: _formReset,
    arriving: _arriving,
  );

  late final Map<BookPage, Widget> _pages = {
    for (final page in BookPage.values) page: widget.pageBuilder(page),
  };

  bool _turning = false;

  Future<void> goTo(BookPage page) async {
    if (_turning || !_controller.isAttached) return;

    final targetIndex = page.index;

    if (_controller.page == targetIndex) return;

    _turning = true;

    try {
      await WidgetsBinding.instance.endOfFrame;

      if (!mounted || !_controller.isAttached) return;

      await _controller.animateToPage(targetIndex);

      if (mounted) {
        _page.value = page;
      }
    } finally {
      _turning = false;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _page.dispose();
    _formReset.dispose();
    _arriving.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<BookPage>(
      valueListenable: _page,
      builder: (context, page, child) => PopScope(
        canPop: page == BookPage.login,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) goTo(BookPage.login);
        },
        child: child!,
      ),
      child: BookScope(
        navigator: _navigator,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              width: constraints.maxWidth,
              height: constraints.maxHeight,
              child: ClipRect(
                child: PageTurnView.builder(
                  controller: _controller,
                  itemCount: BookPage.values.length,
                  itemBuilder: (context, index) {
                    return _pages[BookPage.values[index]]!;
                  },
                  edge: PageTurnEdge.left,
                  drag: null,
                  preloadPages: BookPage.values.length,
                  duration: _duration,
                  curve: Curves.easeInOutCubic,
                  onTurnStart: (_) => PageFeedback.tick(),
                  style: const PageTurnStyle(
                    backgroundColor: Color(0xFFFBF6EA),
                    shadowOpacity: 0.6,
                    shadowBlurRadius: 24,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}