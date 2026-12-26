import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../features/auth/presentation/theme/book_theme.dart';
import 'l10n.dart';

class BookDateField extends StatelessWidget {
  const BookDateField({
    super.key,
    required this.name,
    required this.label,
    this.validator,
  });

  final String name;
  final String label;
  final String? Function(DateTime?)? validator;

  OutlineInputBorder _border(Color color, double width) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: color, width: width),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: BookText.sans(
            size: 13,
            color: const Color(0xFF3F362B),
            weight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 6),

        FormBuilderDateTimePicker(
          name: name,
          format: DateFormat('yyyy-MM-dd'),
          inputType: InputType.date,
          firstDate: DateTime(1900),
          initialDate: DateTime(2006, 8, 3),
          lastDate: DateTime(
            DateTime.now().year - 12,
            DateTime.now().month,
            DateTime.now().day,
          ),
          validator: validator,

          autovalidateMode: AutovalidateMode.onUserInteraction,

          style: BookText.sans(size: 15, color: BookColors.ink),

          decoration: InputDecoration(
            hintText: context.l10n.authBirthDateHint,
            hintStyle: BookText.sans(size: 14, color: BookColors.muted),
            filled: true,
            fillColor: BookColors.paperLight,

            contentPadding: const EdgeInsets.symmetric(vertical: 14),

            prefixIcon: const Icon(
              Icons.calendar_month,
              size: 20,
              color: BookColors.muted,
            ),

            enabledBorder: _border(BookColors.border, 1.5),
            focusedBorder: _border(BookColors.teal, 2),
            border: _border(BookColors.border, 1.5),

            errorBorder: _border(Colors.red, 1.5),
            focusedErrorBorder: _border(Colors.red, 2),

            errorStyle: BookText.sans(size: 12, color: Colors.red),
          ),
        ),
      ],
    );
  }
}
