import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widget/app_button.dart';
import '../../../core/widget/custom_text_field.dart';
import '../../../core/widget/password_field.dart';
import 'google_auth_button.dart';

class AuthFormFields extends StatelessWidget {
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

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'This field is required' : null;

  String? _email(String? value) {
    final error = _required(value);
    if (error != null) return error;
    return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value!.trim())
        ? null
        : 'Enter a valid email address';
  }

  @override
  Widget build(BuildContext context) {
    final registering = nameController != null;
    final action = registering ? 'Sign Up' : 'Sign In';

    void unavailable() {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('This option is not available yet.')),
        );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (registering) ...[
          CustomTextField(
            controller: nameController,
            label: 'Your Name',
            hintText: 'xxxxxxxx',
            keyboardType: TextInputType.name,
            validator: _required,
            autofillHints: const [AutofillHints.name],
          ),
          SizedBox(height: 12.h),
        ],
        CustomTextField(
          controller: identifierController,
          label: 'Email Address',
          hintText: 'xyz@gmail.com',
          keyboardType: registering
              ? TextInputType.emailAddress
              : TextInputType.text,
          validator: registering ? _email : _required,
          autofillHints: [
            registering ? AutofillHints.email : AutofillHints.username,
          ],
        ),
        SizedBox(height: 29.h),
        PasswordField(
          controller: passwordController,
          validator: _required,
          autofillHint: registering
              ? AutofillHints.newPassword
              : AutofillHints.password,
          onSubmitted: (_) => onSubmit(),
          onRecovery: registering ? null : onRecovery ?? unavailable,
        ),
        SizedBox(height: registering ? 40.h : 5.h),
        AppButton(text: action, onPressed: onSubmit, isLoading: isLoading),
        SizedBox(height: 24.h),
        GoogleAuthButton(
          text: '$action With Google',
          onPressed: onGoogle ?? unavailable,
        ),
      ],
    );
  }
}
