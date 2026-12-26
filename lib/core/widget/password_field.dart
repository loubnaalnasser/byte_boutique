import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text_field.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller,
    this.validator,
    this.label = 'Password',
    this.hintText = '••••••••',
    this.labelStyle,
    this.onRecovery,
    this.onSubmitted,
    this.enabled = true,
    this.readOnly = false,
    this.autofillHint = AutofillHints.password,
  });

  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final String label;
  final String hintText;
  final TextStyle? labelStyle;
  final VoidCallback? onRecovery;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final bool readOnly;
  final String autofillHint;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      CustomTextField(
        controller: widget.controller,
        label: widget.label,
        labelStyle: widget.labelStyle,
        hintText: widget.hintText,
        enabled: widget.enabled,
        readOnly: widget.readOnly,
        validator: widget.validator,
        onSubmitted: widget.onSubmitted,
        autofillHints: widget.readOnly ? null : [widget.autofillHint],
        obscureText: widget.readOnly || _hidden,
        suffixIcon: widget.readOnly
            ? null
            : IconButton(
                tooltip: _hidden ? 'Show password' : 'Hide password',
                onPressed: widget.enabled
                    ? () => setState(() => _hidden = !_hidden)
                    : null,
                icon: Icon(
                  _hidden
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 18.r,
                ),
              ),
      ),
      if (widget.onRecovery != null)
        Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: widget.enabled ? widget.onRecovery : null,
              child: const Text('Recovery Password'),
            )),
    ]);
  }
}
