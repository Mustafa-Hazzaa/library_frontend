import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_provider.dart';
import 'package:library_frontend/features/auth/presentation/providers/book_entry_provider.dart';
import 'package:library_frontend/features/auth/presentation/widgets/entering_book.dart';
import 'package:material_ui/material_ui.dart';

/// Lives ABOVE the router (see App.builder), so it can keep playing while
/// the router moves from the login book to the app:
///
///   0.0 - 0.6  the book leaves the shelf and grows until it covers the screen
///   at 0.6     the session opens -> the router builds the app UNDER the cover
///   0.6 - 1.0  the cover swings open and the app is there
class BookEnterOverlay extends ConsumerStatefulWidget {
  const BookEnterOverlay({super.key});

  @override
  ConsumerState<BookEnterOverlay> createState() => _BookEnterOverlayState();
}

class _BookEnterOverlayState extends ConsumerState<BookEnterOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2500),
  );
  Rect? _spine;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _play(BookEntryData entry) async {
    setState(() => _spine = entry.spine);

    // Part 1: leave the shelf and cover the screen.
    await _controller.animateTo(
      0.6,
      duration: const Duration(milliseconds: 1500),
      curve: Curves.linear,
    );
    if (!mounted) return;

    // The screen is covered: open the session. The router redirects to the
    // app and builds it behind the cover.
    ref.read(authProvider.notifier).startSession(entry.session);
    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;

    // Part 2: the cover opens.
    await _controller.animateTo(
      1,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.linear,
    );
    if (!mounted) return;

    setState(() => _spine = null);
    _controller.reset();
    ref.read(bookEntryProvider.notifier).finish();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<BookEntryData?>(bookEntryProvider, (previous, next) {
      if (previous == null && next != null) _play(next);
    });

    final spine = _spine;
    if (spine == null) return const SizedBox.shrink();

    return Positioned.fill(
      child: Material(
        type: MaterialType.transparency,
        // no taps while the book is moving
        child: AbsorbPointer(
          child: EnteringBook(animation: _controller, spine: spine),
        ),
      ),
    );
  }
}
