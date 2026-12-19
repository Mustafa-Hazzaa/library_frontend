import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:page_turn_animation/page_turn_animation.dart';

import '../../../l10n/generated/app_localizations.dart' show AppLocalizations;
import '../data/bill.dart';
import 'bill_book_provider.dart';
import 'widgets/bill_sheet_view.dart';

const _paper = Color(0xFFFBF8F1);
const _paperBack = Color(0xFFEFE9DA); // back side of the page while it curls

class BillBookPage extends ConsumerWidget {
  const BillBookPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final bills = ref.watch(billsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.billBookTitle)),
      body: bills.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        // expand = turn every bill into its sheets, in one flat list.
        data: (list) => _Pad(sheets: list.expand(paginate).toList()),
      ),
    );
  }
}

// The pad: binding at the top, pages that curl UP over the top edge.
class _Pad extends StatefulWidget {
  const _Pad({required this.sheets});
  final List<BillSheet> sheets;

  @override
  State<_Pad> createState() => _PadState();
}

class _PadState extends State<_Pad> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 600));

  // page_turn_animation does not curl a live widget, it curls a PHOTO of it.
  // So we keep a photo (ui.Image) of each page we have shown: sheet index -> photo.
  final GlobalKey _boundaryKey = GlobalKey();
  final Map<int, ui.Image> _shots = {};

  int _index = 0; // the sheet that is showing
  int _dir = 0; // +1 = this page curls away, -1 = previous page curls back in, 0 = idle

  @override
  void initState() {
    super.initState();
    _shootCurrent();
  }

  @override
  void didUpdateWidget(covariant _Pad old) {
    super.didUpdateWidget(old);
    if (old.sheets != widget.sheets) {
      // New data = old photos are wrong.
      _disposeShots();
      _shootCurrent();
    }
  }

  void _disposeShots() {
    for (final image in _shots.values) {
      image.dispose();
    }
    _shots.clear();
  }

  // Take a photo of the page on screen, after the frame has been drawn.
  void _shootCurrent() {
    final idx = _index;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || _shots.containsKey(idx)) return;
      final box = _boundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (box == null) return;
      try {
        final ratio = MediaQuery.of(context).devicePixelRatio; // crisp on every screen
        final image = await box.toImage(pixelRatio: ratio);
        if (!mounted || _index != idx || _shots.containsKey(idx)) {
          image.dispose(); // too late, the page changed meanwhile
          return;
        }
        _shots[idx] = image;
      } catch (_) {
        // The page was not painted yet. The next _shootCurrent() will retry.
      }
    });
  }

  // Which photo does the moving page need?
  //  forward : the page we are on.   backward: the page before it.
  bool _hasShotFor(int dir) => _shots.containsKey(dir == 1 ? _index : _index - 1);

  bool _canGo(int dir) {
    final target = _index + dir;
    return target >= 0 && target < widget.sheets.length;
  }

  void _onDragUpdate(DragUpdateDetails d) {
    if (_c.isAnimating || d.delta.dy == 0) return;
    if (_dir == 0) {
      final dir = d.delta.dy < 0 ? 1 : -1; // finger up = next page
      if (!_canGo(dir) || !_hasShotFor(dir)) return;
      setState(() => _dir = dir);
    }
    // Moving the finger in the flip direction raises the controller value 0 -> 1.
    _c.value += (-d.delta.dy * _dir) / 400;
  }

  Future<void> _onDragEnd(DragEndDetails d) async {
    if (_dir == 0) return;
    final speed = d.velocity.pixelsPerSecond.dy * -_dir; // positive = flip direction
    await _settle(_c.value > 0.5 || speed > 600);
  }

  // Finish the turn (complete = true) or let the page fall back (false).
  Future<void> _settle(bool complete) async {
    await _c.animateTo(complete ? 1 : 0, curve: Curves.easeOut);
    if (!mounted) return;
    setState(() {
      if (complete) _index += _dir;
      _dir = 0;
      _c.value = 0;
      // Keep photos of this page and its neighbours only.
      _shots.removeWhere((i, image) {
        final far = (i - _index).abs() > 1;
        if (far) image.dispose();
        return far;
      });
    });
    _shootCurrent();
  }

  Future<void> _flipNext() async {
    if (_dir != 0 || !_canGo(1) || !_hasShotFor(1)) return;
    setState(() => _dir = 1);
    await _settle(true);
  }

  @override
  void dispose() {
    _c.dispose();
    _disposeShots();
    super.dispose();
  }

  Widget _page(int i) => ColoredBox(
        color: _paper,
        child: FittedBox(
          // If the screen is narrower than 360, the whole page shrinks to fit.
          fit: BoxFit.scaleDown,
          alignment: Alignment.topCenter,
          child: SizedBox(width: 360, child: BillSheetView(sheet: widget.sheets[i])),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        const _Binding(),
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragUpdate: _onDragUpdate,
            onVerticalDragEnd: _onDragEnd,
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) {
                // Idle: show the live page. RepaintBoundary is what lets us photograph it.
                if (_dir == 0) {
                  return RepaintBoundary(key: _boundaryKey, child: _page(_index));
                }

                // Turning: live page underneath, the photo curls on top.
                // forward : next page is underneath, current page (photo) curls away.
                // backward: current page is underneath, previous page (photo) curls in.
                final under = _dir == 1 ? _index + 1 : _index;
                final photo = _shots[_dir == 1 ? _index : _index - 1]!;

                return Stack(
                  fit: StackFit.expand,
                  children: [
                    _page(under),
                    Positioned.fill(
                      child: PageTurnAnimation(
                        image: photo,
                        animation: _c,
                        direction: _dir == 1
                            ? PageTurnDirection.forward
                            : PageTurnDirection.backward,
                        edge: PageTurnEdge.top, // top-bound notepad
                        style: const PageTurnStyle(backgroundColor: _paperBack),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${_index + 1} / ${widget.sheets.length}'),
                FilledButton.icon(
                  onPressed: _canGo(1) ? _flipNext : null,
                  icon: const Icon(Icons.arrow_upward),
                  label: Text(l10n.billFlipUp),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// The fixed strip with the rings the pages hang from.
class _Binding extends StatelessWidget {
  const _Binding();

  @override
  Widget build(BuildContext context) => Container(
        height: 36,
        color: Theme.of(context).colorScheme.primary,
        child: CustomPaint(painter: _RingsPainter(), size: Size.infinite),
      );
}

class _RingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF0F1A2C);
    for (double x = 14; x < size.width; x += 28) {
      canvas.drawCircle(Offset(x, size.height / 2), 5, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
