import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

class BookTextField extends StatefulWidget {
  const BookTextField({
    super.key,
    required this.name,
    required this.label,
    required this.hint,
    required this.icon,
    this.controller,
    this.obscure = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.autofillHints,
    this.suffix,
    this.focusNode,
    this.onSubmitted,
  });

  final String name;
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController? controller;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final Iterable<String>? autofillHints;
  final FocusNode? focusNode;
  final ValueChanged<String?>? onSubmitted;

  final Widget? suffix;

  @override
  State<BookTextField> createState() => _BookTextFieldState();
}

class _BookTextFieldState extends State<BookTextField> {
  late bool _hidden = widget.obscure;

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
          widget.label,
          style: BookText.sans(
            size: 13,
            color: const Color(0xFF3F362B),
            weight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 6),

        FormBuilderTextField(
          autofillHints: widget.autofillHints,

          focusNode: widget.focusNode,
          onSubmitted: widget.onSubmitted,

          name: widget.name,
          controller: widget.controller,
          validator: widget.validator,

          autovalidateMode: AutovalidateMode.onUnfocus,

          obscureText: _hidden,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,

          style: BookText.sans(size: 15, color: BookColors.ink),

          decoration: InputDecoration(
            hintText: widget.hint,

            hintStyle: BookText.sans(size: 15, color: const Color(0xFF7A6F60)),

            filled: true,
            fillColor: BookColors.paperLight,

            contentPadding: const EdgeInsets.symmetric(vertical: 14),

            prefixIcon: Icon(widget.icon, size: 20, color: BookColors.muted),

            suffixIcon: widget.obscure
                ? IconButton(
                    tooltip: _hidden
                        ? context.l10n.authShowPassword
                        : context.l10n.authHidePassword,
                    icon: Icon(
                      _hidden
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 20,
                      color: BookColors.muted,
                    ),
                    onPressed: () {
                      setState(() {
                        _hidden = !_hidden;
                      });
                    },
                  )
                : widget.suffix,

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
