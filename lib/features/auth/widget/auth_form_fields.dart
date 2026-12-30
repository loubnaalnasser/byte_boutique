import 'package:flutter/material.dart';

import '../../../core/utils/app_color.dart';
import '../../../core/utils/text_styles.dart';
import '../../../core/widget/app_button.dart';
import 'google_auth_button.dart';

class AuthFormFields extends StatefulWidget {
  const AuthFormFields({
    super.key,
    this.nameController,
    required this.identifierController,
    required this.passwordController,
    required this.onSubmit,
    required this.isLoading,
    this.onGoogle,
    this.onRecovery,
  });

  final TextEditingController? nameController;
  final TextEditingController identifierController;
  final TextEditingController passwordController;
  final VoidCallback onSubmit;
  final bool isLoading;
  final VoidCallback? onGoogle;
  final VoidCallback? onRecovery;

  @override
  State<AuthFormFields> createState() => _AuthFormFieldsState();
}

class _AuthFormFieldsState extends State<AuthFormFields> {
  bool _hidden = true;

  String? _required(String? v) =>
      v == null || v.trim().isEmpty ? 'This field is required' : null;

  String? _email(String? v) {
    if (_required(v) != null) return _required(v);
    return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(v!.trim())
        ? null
        : 'Enter a valid email address';
  }

  void _unavailable() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('This option is not available yet.')),
    );
  }

  Widget _field(
    String label,
    String hint,
    TextEditingController controller,
    FormFieldValidator<String> validator, {
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyles.rMedium16.copyWith(color: AppColor.grey900),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: controller,
          validator: validator,
          obscureText: isPassword && _hidden,
          onFieldSubmitted: isPassword ? (_) => widget.onSubmit() : null,
          style: TextStyles.pRegular16.copyWith(fontSize: 14),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyles.pRegular16.copyWith(
              fontSize: 14,
              color: const Color(0xFFA0A0A0),
            ),
            filled: true,
            fillColor: const Color(0xFFF7F7F9),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      _hidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                      color: AppColor.grey600,
                    ),
                    onPressed: () => setState(() => _hidden = !_hidden),
                  )
                : null,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final registering = widget.nameController != null;
    final action = registering ? 'Sign Up' : 'Sign In';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (registering) ...[
          _field('Your Name', 'xxxxxxxx', widget.nameController!, _required),
          const SizedBox(height: 12),
        ],
        _field(
          'Email Address',
          'xyz@gmail.com',
          widget.identifierController,
          registering ? _email : _required,
        ),
        const SizedBox(height: 30),
        _field(
          'Password',
          '••••••••',
          widget.passwordController,
          _required,
          isPassword: true,
        ),
        if (!registering)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: widget.onRecovery ?? _unavailable,
              child: Text(
                'Recovery Password',
                style: TextStyles.pRegular16.copyWith(
                  fontSize: 12,
                  color: AppColor.grey600,
                ),
              ),
            ),
          ),
        SizedBox(height: registering ? 40 : 8),
        AppButton(
          text: action,
          onPressed: widget.onSubmit,
          isLoading: widget.isLoading,
        ),
        const SizedBox(height: 24),
        GoogleAuthButton(
          text: '$action With Google',
          onPressed: widget.onGoogle ?? _unavailable,
        ),
      ],
    );
  }
}
