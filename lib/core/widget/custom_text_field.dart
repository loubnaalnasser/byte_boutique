import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.controller,
    this.label,
    this.hintText,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffixIcon,
    this.validator,
    this.onSubmitted,
    this.autofillHints,
    this.prefixIcon,
    this.labelStyle,
    this.hintStyle,
    this.textStyle,
    this.textInputAction,
    this.onChanged,
    this.onTap,
    this.fillColor,
    this.focusNode,
    this.contentPadding,
    this.readOnly = false,
    this.enabled = true,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hintText;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String>? autofillHints;
  final Widget? prefixIcon;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final Color? fillColor;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry? contentPadding;
  final bool readOnly;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: labelStyle ?? theme.titleSmall),
          SizedBox(height: 12.h)
        ],
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: 48.h),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            autofillHints: autofillHints,
            obscureText: obscureText,
            autocorrect: false,
            enableSuggestions: false,
            enabled: enabled,
            style: textStyle ?? theme.bodyMedium,
            focusNode: focusNode,
            readOnly: readOnly,
            onTap: onTap,
            onChanged: onChanged,
            validator: validator,
            onFieldSubmitted: onSubmitted,
            textInputAction: textInputAction ??
                (onSubmitted == null
                    ? TextInputAction.next
                    : TextInputAction.done),
            decoration: InputDecoration(
              hintText: hintText,
              prefixIcon: prefixIcon,
              fillColor: fillColor,
              filled: fillColor == null ? null : true,
              hintStyle: hintStyle,
              contentPadding: contentPadding,
              suffixIcon: suffixIcon,
            ),
          ),
        ),
      ],
    );
  }
}
