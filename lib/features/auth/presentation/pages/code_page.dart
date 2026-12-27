import '../../../../core/errors/app_error.dart';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_auth/smart_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:library_frontend/core/constants/enums.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

import 'package:library_frontend/features/auth/presentation/book/book_scope.dart';
import 'package:library_frontend/features/auth/presentation/heroes/mailbox_hero.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_controller.dart';
import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_hero_frame.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_paper_page.dart';
import 'package:library_frontend/features/auth/presentation/widgets/book_button.dart';
import 'package:library_frontend/features/auth/presentation/widgets/code_boxes.dart';

class CodePage extends ConsumerStatefulWidget {
  const CodePage({super.key});

  @override
  ConsumerState<CodePage> createState() => _CodePageState();
}

class _CodePageState extends ConsumerState<CodePage> {
  final _codeController = TextEditingController();
  AppError? _error;

  BookNavigator? _nav;

  static const int _cooldownSeconds = 60;

  Timer? _timer;
  int _remainingSeconds = _cooldownSeconds;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final nav = BookScope.of(context);

    if (!identical(_nav, nav)) {
      _nav?.formReset.removeListener(_resetForm);
      _nav?.currentPage.removeListener(_onPageChanged);
      _nav = nav;
      nav.formReset.addListener(_resetForm);
      nav.currentPage.addListener(_onPageChanged);
    }
  }

  void _onPageChanged() {
    if (_nav?.currentPage.value != BookPage.code) {
      _stopSmsListener();
      return;
    }

    _codeController.clear();
    setState(() => _error = null);

    _startCooldown();
    _listenForSms();
  }

  // ==========================
  // FORM RESET
  // ==========================

  void _resetForm() {
    _timer?.cancel();

    _codeController.clear();
    setState(() {
      _error = null;
      _remainingSeconds = _cooldownSeconds;
    });
  }

  // ==========================
  // SMS AUTOFILL (Android; iOS uses the keyboard suggestion)
  // ==========================

  bool get _canReadSms =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> _listenForSms() async {
    if (!_canReadSms) return;

    // Android asks the user to allow reading that one message.
    final result = await SmartAuth.instance.getSmsWithUserConsentApi(
      matcher: r'\d{6}',
    );
    final code = result.data?.code;

    if (!mounted || code == null) return;
    _codeController.text = code;
  }

  void _stopSmsListener() {
    if (_canReadSms) SmartAuth.instance.removeUserConsentApiListener();
  }

  // ==========================
  // RESEND COOLDOWN
  // ==========================

  void _startCooldown() {
    _timer?.cancel();

    setState(() {
      _remainingSeconds = _cooldownSeconds;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        _remainingSeconds--;
      });

      if (_remainingSeconds <= 0) {
        timer.cancel();
      }
    });
  }

  // ==========================
  // VERIFY OTP
  // ==========================

  Future<void> _verify() async {
    if (ref.read(authControllerProvider)) return; // already verifying

    FocusScope.of(context).unfocus();

    final controller = ref.read(authControllerProvider.notifier);

    final purpose = controller.otpPurpose;

    final result = await controller.verifyCode(
      _codeController.text,
      animate: true,
    );
    final error = result.error;

    if (!mounted) return;

    if (error != null) {
      setState(() => _error = error);
      return;
    }

    setState(() => _error = null);

    final nav = BookScope.of(context);

    switch (purpose) {
      // The book opens and starts the session. A user who still needs
      // setup already has one, and the router takes them there.
      case OtpPurpose.register:
      case OtpPurpose.google:
        final user = result.user;
        if (user != null && !user.needsSetup) {
          nav.enterFromShelf(user);
        }

      case OtpPurpose.resetPassword:
        nav.goTo(BookPage.newPassword);
        break;
    }
  }

  // ==========================
  // RESEND OTP
  // ==========================

  Future<void> _resend() async {
    if (_remainingSeconds > 0) return;

    _startCooldown();
    _listenForSms();

    final controller = ref.read(authControllerProvider.notifier);

    final error = await controller.resendCode();

    if (!mounted) return;

    if (error != null) {
      _timer?.cancel();

      setState(() {
        _remainingSeconds = 0;
        _error = error;
      });

      return;
    }

    _codeController.clear();
    setState(() => _error = null);
  }

  // ==========================
  // DISPOSE
  // ==========================

  @override
  void dispose() {
    _nav?.formReset.removeListener(_resetForm);
    _nav?.currentPage.removeListener(_onPageChanged);
    _timer?.cancel();
    _stopSmsListener();
    _codeController.dispose();

    super.dispose();
  }

  // ==========================
  // UI
  // ==========================

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);

    final controller = ref.read(authControllerProvider.notifier);

    final phone = controller.registeredPhoneNumber;

    final nav = BookScope.of(context);

    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 250,
        child: const MailboxHero(),
      ),
      children: [
        Text(context.l10n.authCodeTitle, style: BookText.serif()),

        const SizedBox(height: 6),

        Text.rich(
          TextSpan(
            style: BookText.sans(size: 14, height: 1.4),
            children: [
              TextSpan(text: '${context.l10n.authCodeSubPrefix} '),
              TextSpan(
                text: '\u2066${phone ?? ''}\u2069',
                style: const TextStyle(
                  color: Color(0xFF17524F),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          textDirection: Directionality.of(context),
        ),

        TextButton(
          onPressed: () {
            if (controller.otpPurpose == OtpPurpose.resetPassword) {
              nav.goTo(BookPage.forgot);
            } else {
              nav.resetForms();
              nav.goTo(BookPage.login);
            }
          },
          child: Text(
            context.l10n.authWrongNumber,
            textDirection: Localizations.localeOf(context).languageCode == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
            style: BookText.sans(
              size: 14,
              color: BookColors.terracotta,
              weight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: 20),

        Directionality(
          textDirection: TextDirection.ltr,
          child: AutofillGroup(
            child: CodeBoxes(
              controller: _codeController,
              onCompleted: _verify,
              onChanged: (_) {
                if (_error != null) {
                  setState(() => _error = null);
                }
              },
            ),
          ),
        ),

        const SizedBox(height: 14),

        if (_error != null) ...[
          Text(
            _error!.resolve(context.l10n),
            style: BookText.sans(size: 13, color: BookColors.terracotta),
          ),
          const SizedBox(height: 10),
        ],

        BookButton(
          label: context.l10n.authVerify,
          loading: busy,
          onPressed: _verify,
        ),

        const SizedBox(height: 14),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(context.l10n.authDidntGet, style: BookText.sans(size: 14)),
            TextButton(
              onPressed: _remainingSeconds > 0 || busy ? null : _resend,
              child: Text(
                _remainingSeconds > 0
                    ? '${context.l10n.authResend} ($_remainingSeconds)'
                    : context.l10n.authResend,
                style: BookText.sans(
                  size: 14,
                  color: _remainingSeconds > 0
                      ? Colors.grey
                      : BookColors.terracotta,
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