import '../../../../core/widgets/address_field.dart';
import '../../../../core/errors/app_error.dart';

import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/validation/app_validators.dart';
import '../../../../core/widgets/book_date_field.dart';
import '../../../../core/widgets/l10n.dart';
import '../../../../core/constants/enums.dart';
import '../book/book_scope.dart';
import '../providers/auth_controller.dart';
import '../theme/book_theme.dart';
import '../widgets/book_button.dart';
import '../widgets/book_paper_page.dart';
import '../widgets/book_text_field.dart';

class CompleteProfilePage extends ConsumerStatefulWidget {
  const CompleteProfilePage({super.key});

  @override
  ConsumerState<CompleteProfilePage> createState() => _State();
}

class _State extends ConsumerState<CompleteProfilePage> {
  final _formKey = GlobalKey<FormBuilderState>();

  AppError? _error;

  Future<void> _save() async {
    if (ref.read(authControllerProvider)) return;

    FocusScope.of(context).unfocus();

    final form = _formKey.currentState!;

    if (!form.saveAndValidate()) return;

    final address = (form.value['address'] as String?)?.trim();

    final error = await ref
        .read(authControllerProvider.notifier)
        .completeProfile(
          (form.value['phone_number'] as String).trim(),
          form.value['birth_date'] as DateTime,
          address == null || address.isEmpty ? null : address,
        );

    if (!mounted) return;

    setState(() => _error = error);

    if (error == null) {
      BookScope.of(context).goTo(BookPage.code);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final busy = ref.watch(authControllerProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        BookScope.of(context).goTo(BookPage.login);
      },
      child: Scaffold(
        body: BookPaperPage(
          hero: const SizedBox(height: 80),
          children: [
            Text(l10n.authCompleteTitle, style: BookText.serif()),
            const SizedBox(height: 20),
            FormBuilder(
              key: _formKey,
              child: Column(
                children: [
                  BookTextField(
                    name: 'phone_number',
                    label: l10n.authPhoneNumberLabel,
                    hint: '09xxxxxxxx',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    validator: AppValidators.phoneNumber(context),
                  ),
                  const SizedBox(height: 14),
                  BookDateField(
                    name: 'birth_date',
                    label: l10n.birthDate,
                    validator: AppValidators.birthDate(context),
                  ),
                  const SizedBox(height: 14),
                  AddressField(onSubmitted: (_) => _save()),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (_error != null)
              Text(
                _error!.resolve(l10n),
                style: BookText.sans(size: 13, color: BookColors.terracotta),
              ),
            BookButton(
              label: l10n.authCompleteButton,
              loading: busy,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
