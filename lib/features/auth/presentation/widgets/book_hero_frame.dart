import 'package:library_frontend/features/auth/presentation/widgets/book_language_button.dart';
import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

/// The dark picture area at the top of every page.
/// The picture is designed on a fixed 390-wide canvas and scaled to the
/// real screen width with FittedBox, so it looks the same on every phone.
class BookHeroFrame extends StatelessWidget {
  const BookHeroFrame({
    super.key,
    required this.designHeight,
    required this.child,
    this.onBack,
  });

  final double designHeight;
  final Widget child;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return ColoredBox(
      color: BookColors.ink,
      child: Padding(
        padding: EdgeInsets.only(top: top),
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              child: FittedBox(
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: 390,
                  height: designHeight,
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: child,
                  ),
                ),
              ),
            ),

            const Positioned(right: 0, top: 0, child: BookLanguageButton()),

            if (onBack != null)
              Positioned(
                left: 4,
                top: 4,
                child: IconButton(
                  tooltip: context.l10n.authBack,
                  onPressed: onBack,
                  icon: BackButtonIcon(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
