import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';

/// All set picture: a new gold book drops into the gap on the shelf and a
/// check badge pops up. [t] runs 0 -> 1 when the page becomes visible.
class ShelfDoneHero extends StatelessWidget {
  const ShelfDoneHero({super.key, required this.t});
  final Animation<double> t;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: const Size(390, 290), painter: _ShelfPainter(t));
}

class _ShelfPainter extends CustomPainter {
  _ShelfPainter(this.t) : super(repaint: t);
  final Animation<double> t;

  static const _books = <(double, double, Color)>[
    (24, 120, BookColors.terracotta),
    (56, 150, BookColors.teal),
    (88, 104, BookColors.gold),
    (120, 136, BookColors.blue),
    (152, 116, BookColors.cream),
    (228, 140, BookColors.plum),
    (260, 122, BookColors.teal),
    (292, 108, BookColors.gold),
    (324, 132, BookColors.blue),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 390);
    for (final p in const [
      Offset(40, 40),
      Offset(330, 36),
      Offset(250, 60),
      Offset(90, 70),
      Offset(360, 90),
    ]) {
      canvas.drawCircle(p, 1.5, Paint()..color = BookColors.goldBright);
    }
    for (final (x, h, color) in _books) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, 230 - h, 28, h),
          const Radius.circular(2),
        ),
        Paint()..color = color,
      );
      canvas.drawRect(
        Rect.fromLTWH(x, 230 - h, 28, 8),
        Paint()..color = Colors.white.withValues(alpha: 0.3),
      );
    }
    // The new gold book falls from above and bounces into place.
    final land = Curves.easeInOutCubic.transform(
      (t.value / 0.57).clamp(0.0, 1.0),
    );
    final opacity = (t.value / 0.12).clamp(0.0, 1.0);
    canvas.save();
    canvas.translate(0, -230 * (1 - land));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(188, 84, 32, 146),
        const Radius.circular(2),
      ),
      Paint()..color = BookColors.goldBright.withValues(alpha: opacity),
    );
    canvas.drawRect(
      const Rect.fromLTWH(188, 84, 32, 8),
      Paint()..color = Colors.white.withValues(alpha: 0.35 * opacity),
    );
    final mark = Paint()
      ..color = const Color(0xFF8A6B1E).withValues(alpha: opacity);
    canvas.drawRect(const Rect.fromLTWH(196, 120, 16, 2), mark);
    canvas.drawRect(const Rect.fromLTWH(196, 128, 16, 2), mark);
    canvas.restore();
    // Shelf plank
    canvas.drawRect(
      const Rect.fromLTWH(0, 230, 390, 10),
      Paint()..color = BookColors.shelf,
    );
    // Check badge pops
    final pop = Curves.easeOutBack.transform(
      ((t.value - 0.5) / 0.36).clamp(0.0, 1.0),
    );
    if (pop > 0) {
      canvas.save();
      canvas.translate(204, 52);
      canvas.scale(pop);
      canvas.drawCircle(Offset.zero, 17, Paint()..color = BookColors.teal);
      canvas.drawCircle(
        Offset.zero,
        17,
        Paint()
          ..color = BookColors.goldBright
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      canvas.drawPath(
        Path()
          ..moveTo(-8, 0)
          ..lineTo(-2, 6)
          ..lineTo(9, -6),
        Paint()
          ..color = BookColors.paper
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ShelfPainter oldDelegate) => false;
}
