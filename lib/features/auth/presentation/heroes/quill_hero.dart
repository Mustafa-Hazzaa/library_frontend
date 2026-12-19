import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/heroes/paint_utils.dart';

/// New password picture: an open book where a quill writes a wavy line.
class QuillHero extends StatefulWidget {
  const QuillHero({super.key});

  @override
  State<QuillHero> createState() => _QuillHeroState();
}

class _QuillHeroState extends State<QuillHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 4500))
    ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: const Size(390, 290), painter: _BookPainter(_c));
}

class _BookPainter extends CustomPainter {
  _BookPainter(this.t) : super(repaint: t);
  final Animation<double> t;

  Path _poly(List<Offset> pts) {
    final p = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final o in pts.skip(1)) {
      p.lineTo(o.dx, o.dy);
    }
    return p..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 390);
    for (final p in const [
      Offset(40, 40),
      Offset(330, 36),
      Offset(250, 70),
      Offset(90, 96),
      Offset(360, 110),
    ]) {
      canvas.drawCircle(p, 1.5, Paint()..color = BookColors.goldBright);
    }
    // Cover, two pages, spine
    canvas.drawPath(
        _poly(const [
          Offset(46, 98), Offset(195, 118), Offset(344, 98),
          Offset(344, 232), Offset(195, 254), Offset(46, 232),
        ]),
        Paint()..color = BookColors.teal);
    canvas.drawPath(
        _poly(const [Offset(195, 120), Offset(60, 100), Offset(60, 220), Offset(195, 240)]),
        Paint()..color = BookColors.paper);
    canvas.drawPath(
        _poly(const [Offset(195, 120), Offset(330, 100), Offset(330, 220), Offset(195, 240)]),
        Paint()..color = const Color(0xFFFBF6EA));
    canvas.drawLine(const Offset(195, 120), const Offset(195, 240),
        Paint()..color = const Color(0x40000000)..strokeWidth = 3);
    // Text lines on the left page, dashed lines on the right page
    final grey = Paint()
      ..color = BookColors.border
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    for (final y in const [132.0, 152.0, 172.0, 192.0]) {
      canvas.drawLine(Offset(76, y), Offset(180, y + 15), grey);
    }
    for (final y in const [182.0, 202.0]) {
      drawDashed(canvas, Path()..moveTo(214, y)..lineTo(316, y - 15), grey,
          dash: 6, gap: 5);
    }
    // Bookmark ribbon
    canvas.drawPath(
        _poly(const [Offset(168, 238), Offset(180, 238), Offset(180, 278), Offset(174, 270), Offset(168, 278)]),
        Paint()..color = BookColors.terracotta);

    // The wavy line being written (5 little waves)
    final wave = Path()..moveTo(214, 160);
    for (var i = 0; i < 5; i++) {
      wave.relativeQuadraticBezierTo(8, i.isEven ? -12 : 12, 16, 0);
    }
    final metric = wave.computeMetrics().first;
    final progress = (t.value / 0.65).clamp(0.0, 1.0);
    final length = metric.length * progress;
    final fade = t.value > 0.92 ? 1 - (t.value - 0.92) / 0.08 : 1.0;
    canvas.drawPath(
      metric.extractPath(0, length),
      Paint()
        ..color = BookColors.terracotta.withValues(alpha: fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round,
    );
    // The quill follows the tip of the line.
    final tip = metric.getTangentForOffset(length)?.position ?? const Offset(214, 160);
    canvas.save();
    canvas.translate(tip.dx, tip.dy);
    final feather = Path()
      ..moveTo(0, 0)
      ..lineTo(6, -8)
      ..cubicTo(16, -30, 34, -46, 54, -50)
      ..cubicTo(50, -32, 36, -14, 16, -6)
      ..close();
    canvas.drawPath(feather, Paint()..color = BookColors.goldBright);
    canvas.drawPath(
        feather,
        Paint()
          ..color = const Color(0xFF8A6B1E)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1);
    canvas.drawLine(Offset.zero, const Offset(52, -48),
        Paint()..color = const Color(0xFF8A6B1E)..strokeWidth = 1.2);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BookPainter oldDelegate) => false;
}
