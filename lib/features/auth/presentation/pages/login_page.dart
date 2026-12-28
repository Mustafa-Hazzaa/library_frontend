import '../../domain/entities/user.dart';
import '../../../../core/errors/app_error.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_hero_frame.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_text_field.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_or_divider.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_paper_page.dart';
import 'package:library_frontend/features/auth/presentation/widgets/google_button.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_controller.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/heroes/shelf_hero.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_result.dart';

import '../../../../core/constants/enums.dart';
import '../widgets/book_button.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _id = TextEditingController();
  final _password = TextEditingController();
  final _spineKey = GlobalKey();
  bool _spineHidden = false;
  AppError? _error;
  BookNavigator? _nav;
  final _passwordFocus = FocusNode();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final nav = BookScope.of(context);
    if (!identical(nav, _nav)) {
      _nav?.currentPage.removeListener(_onPageChanged);
      _nav = nav..currentPage.addListener(_onPageChanged);
    }
  }

  void _login() {
    if (ref.read(authControllerProvider)) return;

    final auth = ref.read(authControllerProvider.notifier);

    if (_id.text.contains('@')) {
      _finish(auth.signIn(email: _id.text.trim(), password: _password.text));
    } else {
      _finish(auth.signIn(phone: _id.text.trim(), password: _password.text));
    }
  }

  Future<void> _onPageChanged() async {
    final nav = _nav!;
    final user = nav.arriving.value;
    if (user == null || nav.currentPage.value != BookPage.login) return;
    nav.arriving.value = null;

    await WidgetsBinding.instance.endOfFrame;
    if (mounted) await _open(user);
  }

  Future<void> _open(User user) async {
    final rect = _spineRect();
    setState(() {
      _error = null;
      _spineHidden = true;
    });
    await BookScope.of(context).enterApp(rect, user);
  }

  @override
  void dispose() {
    _nav?.currentPage.removeListener(_onPageChanged);
    _id.dispose();
    _password.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Rect _spineRect() {
    final box = _spineKey.currentContext!.findRenderObject()! as RenderBox;
    final topLeft = box.localToGlobal(Offset.zero);
    final bottomRight = box.localToGlobal(box.size.bottomRight(Offset.zero));
    return Rect.fromPoints(topLeft, bottomRight);
  }

  Future<void> _finish(Future<AuthResult> job) async {
    FocusScope.of(context).unfocus();
    final result = await job;
    if (!mounted) return;

    if (result.needsRegistration) {
      setState(() => _error = null);
      BookScope.of(context).goTo(BookPage.googleCompleteProfile);
      return;
    }

    final user = result.user;

    if (result.error != null || user == null) {
      setState(() => _error = result.error);
      return;
    }

    if (user.needsSetup) return;

    await _open(user);
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);
    final auth = ref.read(authControllerProvider.notifier);
    final nav = BookScope.of(context);
    final l10n = context.l10n;

    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 230,
        child: ShelfHero(spineKey: _spineKey, hideSpine: _spineHidden),
      ),
      children: [
        Text(l10n.authWelcomeBack, style: BookText.serif()),
        const SizedBox(height: 4),
        Text(l10n.authWelcomeBackSub, style: BookText.sans()),
        const SizedBox(height: 20),
        BookTextField(
          label: l10n.authIdLabel,
          hint: context.l10n.logInIdHint,
          icon: Icons.phone_outlined,
          controller: _id,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => _passwordFocus.requestFocus(),
          name: "id",
        ),
        const SizedBox(height: 14),
        BookTextField(
          name: "password",
          label: l10n.authPasswordLabel,
          hint: l10n.authPasswordHint,
          icon: Icons.lock_outline,
          controller: _password,
          obscure: true,
          textInputAction: TextInputAction.done,
          focusNode: _passwordFocus,
          onSubmitted: (_) => _login(),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => nav.goTo(BookPage.forgot),
            child: Text(
              l10n.authForgotPassword,
              style: BookText.sans(
                size: 14,
                color: BookColors.terracotta,
                weight: FontWeight.w600,
              ),
            ),
          ),
        ),
        if (_error != null) ...[
          Text(
            _error!.resolve(l10n),
            style: BookText.sans(size: 13, color: BookColors.terracotta),
          ),
          const SizedBox(height: 10),
        ],
        BookButton(
          label: l10n.authOpenShelf,
          loading: busy,
            onPressed: () => _login(),
        ),
        const SizedBox(height: 14),
        BookOrDivider(l10n.authOrContinueWith),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: BookSocialButton(
                icon: Image.asset(
                  'assets/icons/google-logo-48.png',
                  width: 20,
                  height: 20,
                ),
                label: context.l10n.continueWithGoogle,
                onPressed: busy
                    ? null
                    : () => _finish(auth.signInWithGoogle(animate: true)),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.authNewHere, style: BookText.sans(size: 14)),
            TextButton(
              onPressed: () => nav.goTo(BookPage.signUp),
              child: Text(
                l10n.authCreateAccount,
                style: BookText.sans(
                  size: 14,
                  color: BookColors.terracotta,
                  weight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
