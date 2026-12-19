import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/heroes/paint_utils.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

/// Forgot password picture: a paper plane that flies gently by itself.
///  - tap it  -> loop-the-loop        ([loop] animation)
///  - send    -> it flies away        ([away] animation)
class PlaneHero extends StatelessWidget {
  const PlaneHero({
    super.key,
    required this.flight,
    required this.loop,
    required this.away,
    required this.onTapPlane,
  });

  final Animation<double> flight;
  final Animation<double> loop;
  final Animation<double> away;
  final VoidCallback onTapPlane;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        Positioned.fill(child: CustomPaint(painter: _SkyPainter(flight))),
        Positioned(
          left: 153,
          top: 96,
          width: 84,
          height: 84,
          child: AnimatedBuilder(
            animation: Listenable.merge([flight, loop, away]),
            builder: (context, child) {
              // 1) gentle flight
              final u = Curves.easeInOut.transform(flight.value);
              var dx = -80 + 166 * u;
              var dy = 36 - 54 * math.sin(math.pi * u);
              var rot = 0.17 - 0.30 * math.sin(math.pi * u);
              // 2) loop-the-loop: a circle of radius ~43 plus a full turn
              final a = Curves.easeInOut.transform(loop.value) * 2 * math.pi;
              dx += 50 * math.sin(a);
              dy += -43 * (1 - math.cos(a));
              rot += -a;
              // 3) fly away
              final w = Curves.easeIn.transform(away.value);
              dx += 280 * w;
              dy += -210 * w;
              rot += -0.31 * w;
              return Opacity(
                opacity: (1 - w).clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(dx, dy),
                  child: Transform.rotate(
                    angle: rot,
                    child: Transform.scale(scale: 1 - 0.55 * w, child: child),
                  ),
                ),
              );
            },
            child: Semantics(
              button: true,
              label: context.l10n.authPlaneSemantics,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onTapPlane,
                child: CustomPaint(
                    size: const Size(84, 84), painter: _PlanePainter()),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PlanePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 64);
    Path tri(List<Offset> p) => Path()
      ..moveTo(p[0].dx, p[0].dy)
      ..lineTo(p[1].dx, p[1].dy)
      ..lineTo(p[2].dx, p[2].dy)
      ..close();
    canvas.drawPath(
        tri(const [Offset(4, 30), Offset(60, 6), Offset(30, 38)]),
        Paint()..color = BookColors.paper);
    canvas.drawPath(
        tri(const [Offset(30, 38), Offset(60, 6), Offset(40, 58)]),
        Paint()..color = const Color(0xFFC9BFAE));
    canvas.drawPath(
        tri(const [Offset(30, 38), Offset(40, 58), Offset(34, 44)]),
        Paint()..color = const Color(0xFF8A7D68));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SkyPainter extends CustomPainter {
  _SkyPainter(this.flight) : super(repaint: flight);
  final Animation<double> flight;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 390);
    final star = Paint()..color = BookColors.goldBright;
    for (final p in const [
      Offset(40, 40),
      Offset(330, 36),
      Offset(250, 70),
      Offset(90, 96),
      Offset(360, 110),
    ]) {
      canvas.drawCircle(p, 1.5, star);
    }
    // Clouds drift left and right with the flight.
    final shift = -18 + 36 * flight.value;
    final cloud = Paint()..color = const Color(0xFF26344A);
    for (final r in const [
      Rect.fromLTWH(26, 64, 96, 22),
      Rect.fromLTWH(262, 196, 110, 24),
      Rect.fromLTWH(70, 212, 70, 18),
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(r.shift(Offset(shift, 0)),
            Radius.circular(r.height / 2)),
        cloud,
      );
    }
    // Dotted trail.
    final trail = Path()
      ..moveTo(-10, 250)
      ..cubicTo(60, 272, 110, 172, 195, 150)
      ..cubicTo(280, 128, 330, 82, 400, 40);
    drawDashed(
      canvas,
      trail,
      Paint()
        ..color = const Color(0x8CC9BFAE)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
  }

  @override
  bool shouldRepaint(covariant _SkyPainter oldDelegate) => false;
}
