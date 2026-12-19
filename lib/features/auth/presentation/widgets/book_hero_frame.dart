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
    this.tag,
  });

  final double designHeight;
  final Widget child;
  final VoidCallback? onBack;
  final String? tag;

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
              width: double.infinity, // take the full screen width
              child: FittedBox(
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: 390,
                  height: designHeight,
                  // the pictures are drawn left to right in every language
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: child,
                  ),
                ),
              ),
            ),
            if (onBack != null)
              Positioned(
                left: 4,
                top: 4,
                child: IconButton(
                  tooltip: context.l10n.authBack,
                  onPressed: onBack,
                  icon: const Icon(Icons.chevron_left,
                      color: BookColors.paper, size: 32),
                ),
              ),
            if (tag != null)
              Positioned(
                left: 0,
                right: 0,
                bottom: 14,
                child: Text(
                  tag!,
                  textAlign: TextAlign.center,
                  style: BookText.sans(
                      size: 11,
                      color: const Color(0xFFC9BFAE),
                      weight: FontWeight.w600,
                      letterSpacing: BookText.tracking(context, 3)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
