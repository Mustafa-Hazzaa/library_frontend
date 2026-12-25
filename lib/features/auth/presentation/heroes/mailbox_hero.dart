import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:library_frontend/features/auth/presentation/book/page_feedback.dart';

class MailboxHero extends StatefulWidget {
  const MailboxHero({super.key});

  @override
  State<MailboxHero> createState() => _MailboxHeroState();
}

class _MailboxHeroState extends State<MailboxHero>
    with TickerProviderStateMixin {
  late final AnimationController _open = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 550),
  );

  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _open.dispose();
    _float.dispose();
    super.dispose();
  }

  void _toggle() {
    PageFeedback.tick();

    if (_open.isForwardOrCompleted) {
      _open.reverse();
    } else {
      _open.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      width: double.infinity,
      child: Center(
        child: GestureDetector(
          onTap: _toggle,
          child: SizedBox(
            width: 220,
            height: 220,
            child: CustomPaint(
              painter: _MailboxPainter(open: _open, floating: _float),
            ),
          ),
        ),
      ),
    );
  }
}

class _MailboxPainter extends CustomPainter {
  _MailboxPainter({required this.open, required this.floating})
    : super(repaint: Listenable.merge([open, floating]));

  final Animation<double> open;
  final Animation<double> floating;

  static const gold = Color(0xFFD8B46A);
  static const darkGold = Color(0xFF92703D);
  static const teal = Color(0xFF327D79);
  static const darkTeal = Color(0xFF20534F);
  static const cream = Color(0xFFFFF1D5);
  static const red = Color(0xFFC76850);

  Paint _paint(Color color) => Paint()
    ..color = color
    ..isAntiAlias = true;

  void _envelope(Canvas canvas, Rect rect) {
    final shape = RRect.fromRectAndRadius(rect, const Radius.circular(4));

    canvas.drawRRect(shape, _paint(cream));

    final outline = Paint()
      ..color = darkGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawRRect(shape, outline);

    canvas.drawPath(
      Path()
        ..moveTo(rect.left, rect.top)
        ..lineTo(rect.center.dx, rect.center.dy + 3)
        ..lineTo(rect.right, rect.top),
      outline,
    );

    canvas.drawCircle(
      Offset(rect.center.dx, rect.center.dy + 3),
      4,
      _paint(red),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 220);

    final t = Curves.easeInOut.transform(open.value);
    final bob = math.sin(floating.value * math.pi) * 3;

    // Soft shadow.
    canvas.drawOval(
      const Rect.fromLTWH(40, 200, 140, 10),
      _paint(Colors.black.withValues(alpha: 0.12)),
    );

    canvas.save();
    canvas.translate(0, -bob);

    // Wooden post.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(101, 144, 18, 59),
        const Radius.circular(5),
      ),
      _paint(darkGold),
    );

    canvas.drawRect(const Rect.fromLTWH(105, 150, 5, 48), _paint(gold));

    // Mailbox side.
    final side = Path()
      ..moveTo(68, 61)
      ..lineTo(145, 43)
      ..cubicTo(180, 39, 193, 64, 193, 89)
      ..lineTo(193, 140)
      ..lineTo(111, 163)
      ..lineTo(68, 140)
      ..close();

    canvas.drawPath(
      side,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF69A7A0), teal, darkTeal],
        ).createShader(const Rect.fromLTWH(68, 40, 125, 125)),
    );

    // Front arch.
    final front = Path()
      ..moveTo(32, 142)
      ..lineTo(32, 91)
      ..cubicTo(32, 51, 112, 51, 112, 91)
      ..lineTo(112, 160)
      ..close();

    canvas.drawPath(front, _paint(teal));

    // Golden frame.
    final opening = Path()
      ..moveTo(39, 139)
      ..lineTo(39, 92)
      ..cubicTo(39, 61, 105, 61, 105, 92)
      ..lineTo(105, 153)
      ..close();

    canvas.drawPath(opening, _paint(gold));

    // Dark interior.
    final inside = Path()
      ..moveTo(44, 136)
      ..lineTo(44, 93)
      ..cubicTo(44, 68, 100, 68, 100, 93)
      ..lineTo(100, 147)
      ..close();

    canvas.drawPath(inside, _paint(darkTeal));

    // Letters revealed when opened.
    if (t > 0) {
      canvas.save();
      canvas.clipPath(inside);

      final envelopes = [
        const Rect.fromLTWH(38, 76, 43, 30),
        const Rect.fromLTWH(61, 78, 45, 31),
        const Rect.fromLTWH(43, 88, 42, 30),
        const Rect.fromLTWH(58, 95, 46, 32),
        const Rect.fromLTWH(37, 102, 45, 32),
        const Rect.fromLTWH(51, 110, 47, 33),
        const Rect.fromLTWH(39, 121, 44, 30),
        const Rect.fromLTWH(62, 126, 43, 29),
      ];

      for (final envelope in envelopes) {
        _envelope(canvas, envelope);
      }

      canvas.restore();
    }

    // Animated door.
    canvas.save();
    canvas.translate(44, 0);
    canvas.scale(1 - t * 0.94, 1);
    canvas.translate(-44, 0);

    canvas.drawPath(
      inside,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF79B5AB), teal],
        ).createShader(const Rect.fromLTWH(44, 70, 56, 80)),
    );

    // Door handle.
    canvas.drawCircle(const Offset(90, 119), 5, _paint(darkGold));

    canvas.drawCircle(const Offset(89, 117), 3, _paint(gold));

    canvas.restore();

    // Flag.
    canvas.save();
    canvas.translate(155, 117);
    canvas.rotate(t * 1.15);
    canvas.translate(-155, -117);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(153, 74, 4, 45),
        const Radius.circular(2),
      ),
      _paint(gold),
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(156, 74, 24, 16),
        const Radius.circular(3),
      ),
      _paint(red),
    );

    canvas.restore();

    // Flag hinge.
    canvas.drawCircle(const Offset(155, 117), 5, _paint(gold));

    // Decorative side trim.
    canvas.drawLine(
      const Offset(117, 151),
      const Offset(187, 132),
      Paint()
        ..color = gold
        ..strokeWidth = 2,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MailboxPainter oldDelegate) {
    return oldDelegate.open != open || oldDelegate.floating != floating;
  }
}
