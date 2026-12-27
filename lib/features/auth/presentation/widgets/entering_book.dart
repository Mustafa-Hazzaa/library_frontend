import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/pages/cover_page.dart';
import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';

class EnteringBook extends StatelessWidget {
  const EnteringBook({super.key, required this.animation, required this.spine});

  final Animation<double> animation;
  final Rect spine; // where the book sits on the shelf

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final size = MediaQuery.sizeOf(context);
        final t = animation.value;
        final g = (t / 0.6).clamp(0.0, 1.0);
        final o = Curves.easeInOutCubic.transform(
          ((t - 0.6) / 0.4).clamp(0.0, 1.0),
        );

        final pulled = spine.shift(const Offset(0, -46));
        final card = Rect.fromCenter(
          center: Offset(size.width / 2, size.height * 0.44),
          width: size.width * 0.72,
          height: size.height * 0.47,
        );
        final full = Offset.zero & size;

        late Rect rect;
        var tilt = 0.0;
        if (g < 1 / 3) {
          // step 1: pull the book out and tilt it
          final k = Curves.easeInOut.transform(g * 3);
          rect = Rect.lerp(spine, pulled, k)!;
          tilt = -0.105 * k;
        } else if (g < 2 / 3) {
          // step 2: turn it to face us, card sized
          final k = Curves.easeInOut.transform((g - 1 / 3) * 3);
          rect = Rect.lerp(pulled, card, k)!;
          tilt = -0.105 * (1 - k);
        } else {
          // step 3: fill the screen
          final k = Curves.easeInOut.transform((g - 2 / 3) * 3);
          rect = Rect.lerp(card, full, k)!;
        }

        return Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            Positioned.fromRect(
              rect: rect,
              child: Transform.rotate(
                angle: tilt,
                child: Transform(
                  alignment: Alignment.centerLeft,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, -0.0015)
                    ..rotateY(-math.pi * o),
                  child: o < 0.5
                      ? _BookFace(grow: g)
                      : Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.rotationY(math.pi),
                          child: Container(color: BookColors.teal),
                        ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BookFace extends StatelessWidget {
  const _BookFace({required this.grow});
  final double grow;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: BookColors.teal,
        borderRadius: BorderRadius.circular(2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4 * grow),
            blurRadius: 40 * grow,
            offset: Offset(0, 14 * grow),
          ),
        ],
      ),
      child: Stack(
        children: [
          // light band on top of the spine, fades as the book grows
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: 8 * (1 - (grow / 0.3).clamp(0.0, 1.0)),
            child: ColoredBox(color: Colors.white.withValues(alpha: 0.3)),
          ),
          // the gold cover art fades in when the book is big
          Positioned.fill(
            child: Opacity(
              opacity: ((grow - 0.55) / 0.2).clamp(0.0, 1.0),
              child: ClipRect(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: const SizedBox(
                    width: 390,
                    height: 844,
                    child: CoverArt(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
