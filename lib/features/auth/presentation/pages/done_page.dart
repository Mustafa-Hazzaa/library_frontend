import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_hero_frame.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_paper_page.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_button.dart';
import 'package:library_frontend/features/auth/presentation/book/book_page.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/heroes/shelf_done_hero.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

import '../../../../core/constants/enums.dart';

class DonePage extends StatefulWidget {
  const DonePage({super.key});

  @override
  State<DonePage> createState() => _DonePageState();
}

class _DonePageState extends State<DonePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _t = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1400));
  BookNavigator? _nav;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final nav = BookScope.of(context);
    final l10n = context.l10n;
    if (!identical(nav, _nav)) {
      _nav?.currentPage.removeListener(_onPageChanged);
      _nav = nav;
      nav.currentPage.addListener(_onPageChanged);
    }
  }

  /// Play the "new book lands on the shelf" animation each time this page opens.
  void _onPageChanged() {
    if (_nav!.currentPage.value == BookPage.done) {
      _t.forward(from: 0);
    } else {
      _t.reset();
    }
  }

  @override
  void dispose() {
    _nav?.currentPage.removeListener(_onPageChanged);
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nav = BookScope.of(context);
    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 290,
        tag: context.l10n.authShelfReady,
        child: ShelfDoneHero(t: _t),
      ),
      children: [
        Text(context.l10n.authDoneTitle, style: BookText.serif()),
        const SizedBox(height: 6),
        Text(context.l10n.authDoneSub,
            style: BookText.sans(height: 1.4)),
        const SizedBox(height: 20),
        BookButton(
          label: context.l10n.authBackToLogin,
          onPressed: () => nav.goTo(BookPage.login),
        ),
      ],
    );
  }
}
