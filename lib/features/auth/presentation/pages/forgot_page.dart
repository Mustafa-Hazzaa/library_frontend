import '../../../../core/errors/app_error.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:library_frontend/core/validation/app_validators.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_hero_frame.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_text_field.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_paper_page.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_button.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_controller.dart';
import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/book/page_feedback.dart';
import 'package:library_frontend/features/auth/presentation/heroes/plane_hero.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

import '../../../../core/constants/enums.dart' show BookPage;

class ForgotPage extends ConsumerStatefulWidget {
  const ForgotPage({super.key});

  @override
  ConsumerState<ForgotPage> createState() => _ForgotPageState();
}

class _ForgotPageState extends ConsumerState<ForgotPage>
    with TickerProviderStateMixin {
  final _phone = TextEditingController();
  final _formKey = GlobalKey<FormBuilderState>();

  AppError? _error;
  BookNavigator? _nav;

  late final AnimationController _flight = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  )..repeat(reverse: true);

  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  );

  late final AnimationController _away = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final nav = BookScope.of(context);

    if (!identical(_nav, nav)) {
      _nav?.formReset.removeListener(_resetForm);
      _nav = nav;
      nav.formReset.addListener(_resetForm);
    }
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _phone.clear();

    _loop.reset();
    _away.reset();

    setState(() {
      _error = null;
    });
  }

  @override
  void dispose() {
    _nav?.formReset.removeListener(_resetForm);

    _phone.dispose();
    _flight.dispose();
    _loop.dispose();
    _away.dispose();

    super.dispose();
  }

  void _tossPlane() {
    if (_loop.isAnimating || _away.isAnimating) return;

    PageFeedback.tick();
    _loop.forward(from: 0);
  }

  Future<void> _send() async {
    if (ref.read(authControllerProvider)) return;

    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.saveAndValidate() ?? false)) {
      return;
    }

    final error = await ref
        .read(authControllerProvider.notifier)
        .sendResetCode(_phone.text.trim());

    if (!mounted) return;

    if (error != null) {
      setState(() => _error = error);
      return;
    }

    setState(() => _error = null);

    await _away.forward();

    if (!mounted) return;

    BookScope.of(context).goTo(BookPage.code);

    Future<void>.delayed(const Duration(milliseconds: 1400), () {
      if (mounted) _away.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);
    final nav = BookScope.of(context);
    final l10n = context.l10n;

    return FormBuilder(
      key: _formKey,
      child: BookPaperPage(
        hero: BookHeroFrame(
          designHeight: 250,
          onBack: () => nav.goTo(BookPage.login),
          child: PlaneHero(
            flight: _flight,
            loop: _loop,
            away: _away,
            onTapPlane: _tossPlane,
          ),
        ),
        children: [
          Text(
            l10n.authForgotTitle,
            style: BookText.serif(),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.authForgotSub,
            style: BookText.sans(height: 1.4),
          ),
          const SizedBox(height: 20),
          BookTextField(
            name: 'phone',
            label: l10n.authPhoneNumberLabel,
            hint: '09xxxxxxxx',
            icon: Icons.phone_outlined,
            controller: _phone,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _send(),
            validator: AppValidators.phoneNumber(context),
          ),
          const SizedBox(height: 14),
          if (_error != null) ...[
            Text(
              _error!.resolve(l10n),
              style: BookText.sans(
                size: 13,
                color: BookColors.terracotta,
              ),
            ),
            const SizedBox(height: 10),
          ],
          BookButton(
            label: l10n.authSendReset,
            loading: busy,
            onPressed: _send,
          ),
        ],
      ),
    );
  }
}