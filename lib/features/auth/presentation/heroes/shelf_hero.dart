import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

/// Log in picture: a shelf of books, one of them leaning (and wobbling).
/// The second book is the one that leaves the shelf after a good log in.
class ShelfHero extends StatefulWidget {
  const ShelfHero({super.key, required this.spineKey, required this.hideSpine});

  final GlobalKey spineKey;
  final bool hideSpine;

  @override
  State<ShelfHero> createState() => _ShelfHeroState();
}

class _ShelfHeroState extends State<ShelfHero>
    with SingleTickerProviderStateMixin {
  static const _spines = <(int, Color)>[
    (92, BookColors.terracotta),
    (108, BookColors.teal),
    (80, BookColors.gold),
    (100, BookColors.blue),
    (88, BookColors.cream),
    (106, BookColors.plum),
    (96, BookColors.teal),
    (100, BookColors.gold), // index 7: the leaning book
    (84, BookColors.terracotta),
    (98, BookColors.blue),
  ];

  late final AnimationController _wobble = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _wobble.dispose();
    super.dispose();
  }

  Widget _spine(int i, {Key? key}) {
    final (height, color) = _spines[i];
    return Container(
      key: key,
      width: 28,
      height: height.toDouble(),
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: Container(height: 8, color: Colors.white.withValues(alpha: 0.3)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final books = <Widget>[];
    for (var i = 0; i < _spines.length; i++) {
      final gap = i == 0 ? 0.0 : (i == 7 ? 10.0 : (i == 8 ? 22.0 : 4.0));
      books.add(SizedBox(width: gap));
      if (i == 7) {
        books.add(AnimatedBuilder(
          animation: _wobble,
          child: _spine(i),
          builder: (context, child) => Transform.rotate(
            angle: 0.244 + 0.06 * _wobble.value,
            alignment: Alignment.bottomLeft,
            child: child,
          ),
        ));
      } else if (i == 1) {
        books.add(Visibility(
          visible: !widget.hideSpine,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: _spine(i, key: widget.spineKey),
        ));
      } else {
        books.add(_spine(i));
      }
    }

    return Stack(
      children: [
        Positioned(
          left: 24,
          top: 48,
          child: Row(
            children: [
              const Icon(Icons.auto_stories_outlined,
                  size: 36, color: BookColors.paper),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.authBrandName,
                      style: BookText.serif(
                          size: 26, color: BookColors.paper, height: 1.1)),
                  Text(l10n.authBrandTagline,
                      style: BookText.sans(
                          size: 13, color: const Color(0xFFC9BFAE))),
                ],
              ),
            ],
          ),
        ),
        const Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 10,
          child: ColoredBox(color: BookColors.shelf),
        ),
        Positioned(
          left: 24,
          bottom: 10,
          child: SizedBox(
            height: 110,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: books,
            ),
          ),
        ),
      ],
    );
  }
}
