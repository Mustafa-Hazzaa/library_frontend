import 'dart:math' as math;

import 'package:library_frontend/features/auth/domain/entities/auth_session.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/book/leaf_page.dart';
import 'package:library_frontend/features/auth/presentation/book/page_feedback.dart';
import 'package:material_ui/material_ui.dart';
import 'package:page_turn_animation/page_turn_animation.dart';

import '../../../../core/constants/enums.dart';

/// The book: a [PageTurnView] (package page_turn_animation) whose sheets are
/// the real pages (cover, log in, sign up, ...) with 4 blank leaves between
/// them, like this:
///
///   0 cover | 1 login | 2-5 leaves | 6 signUp | 7-10 leaves | 11 forgot ...
///
/// To go to another page we turn the sheets in between ONE AFTER ANOTHER
/// (nextPage / previousPage), so the book riffles. The whole trip always
/// takes the same time: more sheets -> each one turns faster.
class BookStack extends StatefulWidget {
  const BookStack({
    super.key,
    required this.pageBuilder,
    required this.onEnterApp,
    this.initialPage = BookPage.cover,
  });

  final Widget Function(BookPage page) pageBuilder;
  final Future<void> Function(Rect spineRect, AuthSession session) onEnterApp;

  /// Which page is open at the start (the cover, or a deep link).
  final BookPage initialPage;

  @override
  State<BookStack> createState() => _BookStackState();
}

class _BookStackState extends State<BookStack> {
  static const int _leavesPerGap = 4;
  static const int _step = _leavesPerGap + 1; // sheets from one page to the next
  static const Duration _total = Duration(milliseconds: 1100);

  /// Sheet number of each real page.
  static int _indexOf(BookPage page) =>
      page == BookPage.cover ? 0 : 1 + (page.index - 1) * _step;

  static final int _itemCount = _indexOf(BookPage.values.last) + 1;

  late final PageTurnController _controller =
      PageTurnController(initialPage: _indexOf(widget.initialPage));
  late final ValueNotifier<BookPage> _page = ValueNotifier(widget.initialPage);
  late final BookNavigator _navigator = BookNavigator(
    goTo: goTo,
    enterApp: (rect, session) => widget.onEnterApp(rect, session),
    currentPage: _page,
  );

  /// The real pages are built once, so their state (typed text) is kept.
  late final Map<BookPage, Widget> _pages = {
    for (final page in BookPage.values) page: widget.pageBuilder(page),
  };

  Duration _duration = _total;
  Curve _curve = Curves.easeInOutCubic;
  bool _turning = false;

  @override
  void dispose() {
    _controller.dispose();
    _page.dispose();
    super.dispose();
  }

  /// The real page at sheet [index], or null when it is a blank leaf.
  BookPage? _pageAt(int index) {
    if (index == 0) return BookPage.cover;
    if ((index - 1) % _step != 0) return null;
    final page = (index - 1) ~/ _step + 1;
    return page < BookPage.values.length ? BookPage.values[page] : null;
  }

  Widget _item(BuildContext context, int index) {
    final page = _pageAt(index);
    if (page != null) return _pages[page]!;
    // leaf number = sheet number minus the real pages before it, plus 1
    final realBefore = 2 + (index - 1) ~/ _step;
    return LeafPage(number: index - realBefore + 1);
  }

  Future<void> goTo(BookPage target) async {
    if (_turning || target == _page.value || !_controller.isAttached) return;
    _turning = true;

    final from = _controller.page;
    final to = _indexOf(target);
    final steps = (to - from).abs();
    final forward = to > from;

    // One sheet: a slow, smooth turn. Many sheets: a quick flurry in which
    // every sheet gets a share of the same total time.
    setState(() {
      _duration = steps == 1
          ? _total
          : Duration(
              milliseconds: math.max(50, _total.inMilliseconds ~/ steps));
      _curve = steps == 1 ? Curves.easeInOutCubic : Curves.linear;
    });
    await WidgetsBinding.instance.endOfFrame; // let the view take the new speed

    for (var i = 0; i < steps && mounted; i++) {
      if (forward) {
        await _controller.nextPage();
      } else {
        await _controller.previousPage();
      }
    }
    if (!mounted) return;
    _page.value = target; // tells the pages (e.g. the last one) they are open
    _turning = false;
  }

  @override
  Widget build(BuildContext context) {
    return BookScope(
      navigator: _navigator,
      // The turning sheet is drawn past the view; keep it inside the screen.
      child: ClipRect(
        child: PageTurnView.builder(
          controller: _controller,
          itemCount: _itemCount,
          itemBuilder: _item,
          // The spine is always on the left, in Arabic too (the book art is
          // drawn that way).
          edge: PageTurnEdge.left,
          // The forms inside the pages need their own drags: turn by code only.
          drag: null,
          // Keep every page built so typed text is not lost.
          preloadPages: _itemCount,
          duration: _duration,
          curve: _curve,
          onTurnStart: (_) => PageFeedback.tick(),
          style: const PageTurnStyle(
            backgroundColor: Color(0xFFFBF6EA), // plain paper on the back
            shadowOpacity: 0.6,
            shadowBlurRadius: 24,
          ),
        ),
      ),
    );
  }
}
