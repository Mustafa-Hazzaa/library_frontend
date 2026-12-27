import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';

class CodeBoxes extends StatefulWidget {
  const CodeBoxes({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onCompleted,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  /// Called once all 6 digits are in, typed or auto-filled.
  final VoidCallback onCompleted;

  @override
  State<CodeBoxes> createState() => _CodeBoxesState();
}

class _CodeBoxesState extends State<CodeBoxes> {
  final _focusNode = FocusNode();

  String _code = '';

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
    widget.controller.addListener(_changed);
  }

  void _onFocusChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    _focusNode.removeListener(_onFocusChanged);
    _focusNode.dispose();
    super.dispose();
  }

  void _changed() {
    final value = widget.controller.text;
    if (value == _code) return; // cursor moves also notify

    setState(() {
      _code = value;
    });

    widget.onChanged(value);
    if (value.length == 6) widget.onCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [for (var i = 0; i < 6; i++) _buildBox(i)],
          ),

          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: widget.controller,

                focusNode: _focusNode,
                enableInteractiveSelection: false,
                showCursor: false,

                keyboardType: TextInputType.number,

                // Enable SMS OTP autofill.
                autofillHints: const [AutofillHints.oneTimeCode],

                maxLength: 6,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],

                decoration: const InputDecoration(counterText: ''),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBox(int index) {
    final hasValue = index < _code.length;

    final isActive = _focusNode.hasFocus && index == _code.length.clamp(0, 5);

    return Container(
      width: 46,
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: BookColors.paperLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? BookColors.teal : BookColors.border,
          width: isActive ? 2 : 1.5,
        ),
      ),
      child: Text(
        hasValue ? _code[index] : '',
        style: BookText.serif(size: 22),
      ),
    );
  }
}
