import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';

class CodeBoxes extends StatefulWidget {
  const CodeBoxes({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  State<CodeBoxes> createState() => _CodeBoxesState();
}

class _CodeBoxesState extends State<CodeBoxes> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  String _code = '';

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
  }

  void _onFocusChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _changed(String value) {
    setState(() {
      _code = value;
    });

    widget.onChanged(value);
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
                controller: _controller,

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

                onChanged: _changed,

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
