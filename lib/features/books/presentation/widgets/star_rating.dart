import 'package:material_ui/material_ui.dart';

class StarRating extends StatelessWidget {
  const StarRating({
    super.key,
    required this.rating,
    this.size = 18,
    this.color = const Color(0xFFFFD23F),
  });

  final double rating;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final empty = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.15);
    final fraction = (rating / 5).clamp(0.0, 1.0);

    Widget row(Color c) => Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            5,
            (_) => Icon(Icons.star_rounded, size: size, color: c),
          ),
        );

    return Semantics(
      label: '${rating.toStringAsFixed(1)} out of 5 stars',
      child: ExcludeSemantics(
        child: Stack(
          children: [
            row(empty),
            ClipRect(
              clipper: _FractionClipper(fraction),
              child: row(color),
            ),
          ],
        ),
      ),
    );
  }
}

class _FractionClipper extends CustomClipper<Rect> {
  _FractionClipper(this.fraction);

  final double fraction;

  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, size.width * fraction, size.height);

  @override
  bool shouldReclip(_FractionClipper old) => old.fraction != fraction;
}