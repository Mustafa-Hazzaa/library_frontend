import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/validation/app_validators.dart';
import '../../../../core/widgets/book_date_field.dart';
import '../book/book_scope.dart';
import '../heroes/cards_hero.dart';
import '../providers/auth_controller.dart';
import '../providers/auth_result.dart';
import '../theme/book_theme.dart';
import '../widgets/book_button.dart';
import '../widgets/book_hero_frame.dart';
import '../widgets/book_or_divider.dart';
import '../widgets/book_paper_page.dart';
import '../widgets/book_password_field.dart';
import '../widgets/google_button.dart';
import '../widgets/book_text_field.dart';

class SignUpPage extends ConsumerStatefulWidget {
  const SignUpPage({super.key});

  @override
  ConsumerState<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends ConsumerState<SignUpPage> {
  final _formKey = GlobalKey<FormBuilderState>();

  final _name = TextEditingController();
  final _password = TextEditingController();

  AuthError? _error;

  @override
  void initState() {
    super.initState();

    _name.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _name.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    FocusScope.of(context).unfocus();
    final form = _formKey.currentState;

    if (form == null || !form.saveAndValidate()) {
      return;
    }

    final values = form.value;
    final address = (values['address'] as String?)?.trim();

    final auth = ref.read(authControllerProvider.notifier);

    await _done(
      auth
          .register(
            name: (values['name'] as String).trim(),
            email: (values['email'] as String).trim(),
            password: values['password'] as String,
            passwordConfirmation: values['password_confirmation'] as String,
            phoneNumber: (values['phone_number'] as String).trim(),
            birthDate: values['birth_date'] as DateTime,
            address: address == null || address.isEmpty ? null : address,
          )
          .then((error) {
            // Ask the password manager to save, only after a successful sign-up.
            if (error == null) TextInput.finishAutofillContext();
            return error;
          }),
    );
  }

  Future<void> _google() async {
    final result = await ref
        .read(authControllerProvider.notifier)
        .signInWithGoogle();

    if (!mounted) return;
    setState(() => _error = result.error);

    if (result.needsRegistration) {
      BookScope.of(context).goTo(BookPage.googleCompleteProfile);
    }
  }

  Future<void> _done(Future<AuthError?> job) async {
    final error = await job;

    if (!mounted) return;

    if (error != null) {
      setState(() => _error = error);
      return;
    }

    setState(() => _error = null);

    BookScope.of(context).goTo(BookPage.code);
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(authControllerProvider);
    final nav = BookScope.of(context);

    return BookPaperPage(
      hero: BookHeroFrame(
        designHeight: 210,
        onBack: () => nav.goTo(BookPage.login),
        child: CardsHero(name: _name.text),
      ),
      children: [
        Text(context.l10n.authGetCardTitle, style: BookText.serif()),

        const SizedBox(height: 20),

        AutofillGroup(
          child: FormBuilder(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Full name
                BookTextField(
                  name: 'name',
                  label: context.l10n.authFullNameLabel,
                  hint: context.l10n.authFullNameHint,
                  icon: Icons.person_outline,
                  controller: _name,
                  validator: AppValidators.fullName(context),
                  autofillHints: const [AutofillHints.name],
                ),

                const SizedBox(height: 14),

                // Phone number
                BookTextField(
                  name: 'phone_number',
                  label: context.l10n.authPhoneNumberLabel,
                  hint: '09xxxxxxxx',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: AppValidators.phoneNumber(context),
                  autofillHints: const [AutofillHints.telephoneNumber],
                ),

                const SizedBox(height: 14),

                // Email
                BookTextField(
                  name: 'email',
                  label: context.l10n.authEmailLabel,
                  hint: 'you@example.com',
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: AppValidators.email(context),
                  autofillHints: const [AutofillHints.email],
                ),

                const SizedBox(height: 14),

                // Password
                BookPasswordField(
                  name: 'password',
                  controller: _password,
                  label: context.l10n.authPasswordLabel,
                  hint: context.l10n.authPasswordHint8,
                  textInputAction: TextInputAction.next,
                  showStrength: true,
                  isNewPassword: true,
                ),

                const SizedBox(height: 14),

                // Confirm password
                BookTextField(
                  name: 'password_confirmation',
                  label: context.l10n.authConfirmPasswordLabel,
                  hint: context.l10n.authConfirmPasswordHint,
                  icon: Icons.lock_outline,
                  obscure: true,
                  autofillHints: const [AutofillHints.newPassword],
                  validator: (value) {
                    return AppValidators.confirmPassword(
                      context,
                      _password.text,
                    )(value);
                  },
                ),

                const SizedBox(height: 14),

                BookDateField(
                  name: 'birth_date',
                  label: context.l10n.birthDate,
                  validator: AppValidators.birthDate(context),
                ),

                const SizedBox(height: 14),

                // Address
                BookTextField(
                  name: 'address',
                  label: context.l10n.address,
                  hint: context.l10n.enterYourAddress,
                  icon: Icons.location_on_outlined,
                  validator: AppValidators.address(context),
                ),
              ],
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
          label: context.l10n.authGetCardButton,
          loading: busy,
          onPressed: _register,
        ),

        const SizedBox(height: 14),

        BookOrDivider(context.l10n.authOrSignUpWith),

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
                onPressed: busy ? null : _google,
              ),
            ),
            const SizedBox(width: 10),
          ],
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              context.l10n.authAlreadyMember,
              style: BookText.sans(size: 14),
            ),
            TextButton(
              onPressed: () => nav.goTo(BookPage.login),
              child: Text(
                context.l10n.authLogIn,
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