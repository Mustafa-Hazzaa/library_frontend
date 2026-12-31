import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/theme/book_theme.dart';
import '../../features/auth/presentation/widgets/book_text_field.dart';
import '../validation/app_validators.dart';
import 'address_picker_screen.dart';
import 'l10n.dart';

class AddressField extends StatelessWidget {
  const AddressField({super.key, this.onSubmitted});

  final ValueChanged<String?>? onSubmitted;

  Future<void> _pick(BuildContext context) async {
    final form = FormBuilder.of(context);
    FocusScope.of(context).unfocus();

    final address = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const AddressPickerScreen()),
    );

    if (address != null) form?.fields['address']?.didChange(address);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        BookTextField(
          name: 'address',
          label: l10n.address,
          hint: l10n.enterYourAddress,
          icon: Icons.location_on_outlined,
          validator: AppValidators.address(context),
          textInputAction: TextInputAction.done,
          onSubmitted: onSubmitted,
          suffix: IconButton(
            tooltip: l10n.chooseOnMap,
            icon: const Icon(Icons.map_outlined, color: BookColors.muted),
            onPressed: () => _pick(context),
          ),
        ),
        SizedBox(height: 4),
        Text(
          l10n.addressHelper,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: BookColors.muted),
        ),
      ],
    );
  }
}
