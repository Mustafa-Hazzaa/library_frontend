import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';

/// Six boxes for the verification code. Focus jumps to the next box.
class CodeBoxes extends StatefulWidget {
  const CodeBoxes({super.key, required this.onChanged});
  final ValueChanged<String> onChanged;

  @override
  State<CodeBoxes> createState() => _CodeBoxesState();
}

class _CodeBoxesState extends State<CodeBoxes> {
  final _controllers = List.generate(6, (_) => TextEditingController());
  final _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _changed(int i, String value) {
    if (value.isNotEmpty && i < 5) _focusNodes[i + 1].requestFocus();
    if (value.isEmpty && i > 0) _focusNodes[i - 1].requestFocus();
    widget.onChanged(_controllers.map((c) => c.text).join());
  }

  OutlineInputBorder _border(Color color, double width) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var i = 0; i < 6; i++)
          SizedBox(
            width: 46,
            height: 56,
            child: TextField(
              controller: _controllers[i],
              focusNode: _focusNodes[i],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: BookText.serif(size: 22),
              onChanged: (v) => _changed(i, v),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: BookColors.paperLight,
                contentPadding: EdgeInsets.zero,
                enabledBorder: _border(BookColors.border, 1.5),
                focusedBorder: _border(BookColors.teal, 2),
                border: _border(BookColors.border, 1.5),
              ),
            ),
          ),
      ],
    );
  }
}
