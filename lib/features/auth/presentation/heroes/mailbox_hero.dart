import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/book/page_feedback.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

/// Check your inbox picture: a little house at night with a mailbox.
/// Tap the mailbox: the door opens, the flag drops, letters are inside.
class MailboxHero extends StatefulWidget {
  const MailboxHero({super.key});

  @override
  State<MailboxHero> createState() => _MailboxHeroState();
}

class _MailboxHeroState extends State<MailboxHero>
    with TickerProviderStateMixin {
  late final AnimationController _smoke = AnimationController(
      vsync: this, duration: const Duration(seconds: 3))
    ..repeat();
  late final AnimationController _wave = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1600))
    ..repeat(reverse: true);
  late final AnimationController _open = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 500));

  @override
  void dispose() {
    _smoke.dispose();
    _wave.dispose();
    _open.dispose();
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
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _HousePainter(smoke: _smoke, wave: _wave, open: _open),
          ),
        ),
        // Invisible tap area on top of the mailbox.
        Positioned(
          left: 262,
          top: 90,
          width: 112,
          height: 130,
          child: Semantics(
            button: true,
            label: context.l10n.authMailboxSemantics,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _toggle,
            ),
          ),
        ),
      ],
    );
  }
}

class _HousePainter extends CustomPainter {
  _HousePainter({required this.smoke, required this.wave, required this.open})
      : super(repaint: Listenable.merge([smoke, wave, open]));

  final Animation<double> smoke;
  final Animation<double> wave;
  final Animation<double> open;

  Paint _fill(Color c) => Paint()..color = c;

  Path _arch(double x0, double x1, double rx, double ry) => Path()
    ..moveTo(x0, 196)
    ..lineTo(x0, 172)
    ..arcToPoint(Offset(x1, 172), radius: Radius.elliptical(rx, ry))
    ..lineTo(x1, 196)
    ..close();

  void _envelope(Canvas c, Rect r, double degrees, Offset pivot, Color fill,
      Color stroke,
      {bool seal = false}) {
    c.save();
    c.translate(pivot.dx, pivot.dy);
    c.rotate(degrees * math.pi / 180);
    c.translate(-pivot.dx, -pivot.dy);
    final rr = RRect.fromRectAndRadius(r, const Radius.circular(2));
    c.drawRRect(rr, _fill(fill));
    final line = Paint()
      ..color = stroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    c.drawRRect(rr, line);
    final tip = Offset(r.center.dx, r.top + r.height * 0.55);
    c.drawPath(
        Path()
          ..moveTo(r.left, r.top)
          ..lineTo(tip.dx, tip.dy)
          ..lineTo(r.right, r.top),
        line);
    if (seal) c.drawCircle(tip, 3.5, _fill(BookColors.terracotta));
    c.restore();
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 390);
    final o = Curves.easeOut.transform(open.value);

    // Stars
    for (final p in const [
      Offset(40, 40),
      Offset(330, 36),
      Offset(250, 60),
      Offset(90, 70),
      Offset(360, 90),
    ]) {
      canvas.drawCircle(p, 1.5, _fill(BookColors.goldBright));
    }
    // Ground and path
    canvas.drawRect(const Rect.fromLTWH(0, 236, 390, 54), _fill(const Color(0xFF14202E)));
    canvas.drawPath(
        Path()
          ..moveTo(96, 236)
          ..lineTo(126, 236)
          ..lineTo(150, 290)
          ..lineTo(72, 290)
          ..close(),
        _fill(const Color(0xFF2C3A4E)));
    // Chimney smoke (two puffs, half a cycle apart)
    for (final phase in const [0.0, 0.5]) {
      final u = (smoke.value + phase) % 1;
      canvas.drawCircle(
        Offset(157 + 14 * u, 76 - 40 * u),
        6 * (0.6 + 0.9 * u),
        _fill(const Color(0xFF3A4A62).withValues(alpha: 0.7 * (1 - u))),
      );
    }
    // House
    canvas.drawRect(const Rect.fromLTWH(150, 86, 14, 30), _fill(BookColors.plum));
    canvas.drawRect(const Rect.fromLTWH(36, 130, 150, 106), _fill(BookColors.cream));
    canvas.drawPath(
        Path()
          ..moveTo(24, 132)
          ..lineTo(111, 76)
          ..lineTo(198, 132)
          ..close(),
        _fill(BookColors.terracotta));
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            const Rect.fromLTWH(96, 176, 30, 60), const Radius.circular(3)),
        _fill(BookColors.teal));
    canvas.drawCircle(const Offset(118, 208), 2.4, _fill(BookColors.goldBright));
    final glow = 0.85 + 0.15 * math.sin(smoke.value * 2 * math.pi);
    final window = _fill(BookColors.goldBright.withValues(alpha: glow));
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            const Rect.fromLTWH(52, 152, 28, 28), const Radius.circular(2)),
        window);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            const Rect.fromLTWH(142, 152, 28, 28), const Radius.circular(2)),
        window);
    final bar = Paint()
      ..color = const Color(0xFFB49A5A)
      ..strokeWidth = 1.5;
    for (final x in const [66.0, 156.0]) {
      canvas.drawLine(Offset(x, 152), Offset(x, 180), bar);
    }
    canvas.drawLine(const Offset(52, 166), const Offset(80, 166), bar);
    canvas.drawLine(const Offset(142, 166), const Offset(170, 166), bar);

    // Mailbox: post and body
    canvas.drawRect(const Rect.fromLTWH(300, 196, 8, 42), _fill(BookColors.shelf));
    canvas.drawPath(_arch(268, 340, 36, 24), _fill(BookColors.blue));
    final inside = _arch(274, 334, 30, 18);
    canvas.drawPath(inside, _fill(const Color(0xFF0E1722)));

    // Letters inside - they appear when the door opens
    final a = ((open.value - 0.4) / 0.6).clamp(0.0, 1.0);
    if (a > 0) {
      canvas.save();
      canvas.clipPath(inside);
      canvas.translate(0, 10 * (1 - a));
      _envelope(canvas, const Rect.fromLTWH(278, 166, 46, 30), -8,
          const Offset(296, 190), const Color(0xFFE8DCC3), const Color(0xFFB9AB90));
      _envelope(canvas, const Rect.fromLTWH(290, 160, 46, 34), 6,
          const Offset(310, 190), BookColors.paper, const Color(0xFFC9BFAE),
          seal: true);
      _envelope(canvas, const Rect.fromLTWH(284, 176, 44, 26), -3,
          const Offset(300, 190), const Color(0xFFFBF6EA), const Color(0xFFC9BFAE));
      canvas.restore();
    }

    // Door: shrinks sideways towards its hinge (x = 274)
    canvas.save();
    canvas.translate(274, 0);
    canvas.scale(1 - 0.88 * o, 1);
    canvas.translate(-274, 0);
    canvas.drawPath(_arch(274, 334, 30, 18), _fill(const Color(0xFF7F93C9)));
    canvas.drawCircle(const Offset(324, 182), 2.6, _fill(BookColors.ink));
    canvas.restore();

    // Flag: waves while closed, drops when opened
    final angle = (70 * open.value) + (-9 * wave.value) * (1 - open.value);
    canvas.save();
    canvas.translate(342, 192);
    canvas.rotate(angle * math.pi / 180);
    canvas.translate(-342, -192);
    canvas.drawRect(const Rect.fromLTWH(342, 150, 3, 42), _fill(const Color(0xFFD9D2C2)));
    canvas.drawRect(const Rect.fromLTWH(345, 150, 22, 14), _fill(BookColors.terracotta));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _HousePainter oldDelegate) => false;
}
