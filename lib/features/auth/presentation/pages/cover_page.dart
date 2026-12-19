import 'package:library_frontend/core/constants/enums.dart' show BookPage;
import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/book/book_page.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

/// The closed book. Tap it and the cover turns.
class CoverPage extends StatelessWidget {
  const CoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.authCoverSemantics,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => BookScope.of(context).goTo(BookPage.login),
        child: const CoverArt(showHint: true),
      ),
    );
  }
}

/// The picture of the cover (also used by the "enter the book" overlay).
class CoverArt extends StatelessWidget {
  const CoverArt({super.key, this.showHint = false});
  final bool showHint;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ColoredBox(
      color: BookColors.teal,
      child: Stack(
        children: [
          const Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 22,
              child: ColoredBox(color: BookColors.tealDark)),
          Positioned(
            left: 56,
            top: 36,
            right: 36,
            bottom: 36,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: BookColors.goldBright, width: 2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: BookColors.goldBright.withValues(alpha: 0.5)),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.auto_stories_outlined,
                            size: 64, color: BookColors.goldBright),
                        const SizedBox(height: 16),
                        Text(l10n.authBrandName,
                            style: BookText.serif(
                                size: 56,
                                color: BookColors.goldBright,
                                height: 1)),
                        const SizedBox(height: 16),
                        Text(l10n.authCoverSubtitle,
                            style: BookText.sans(
                                size: 12,
                                color: BookColors.cream,
                                weight: FontWeight.w600,
                                letterSpacing: BookText.tracking(context, 4))),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (showHint)
            const Positioned(
                left: 0, right: 0, bottom: 72, child: Center(child: _Hint())),
        ],
      ),
    );
  }
}

class _Hint extends StatefulWidget {
  const _Hint();

  @override
  State<_Hint> createState() => _HintState();
}

class _HintState extends State<_Hint> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(seconds: 1))
    ..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 1, end: 0.5).animate(_c),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: BookColors.goldBright, width: 1.5),
          borderRadius: BorderRadius.circular(99),
        ),
        child: Text(context.l10n.authCoverTap,
            style: BookText.sans(
                size: 13, color: BookColors.paper, weight: FontWeight.w600)),
      ),
    );
  }
}
