import 'package:flutter/material.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/app_button.dart';

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key, required this.name, required this.email});

  final String name;
  final String email;

  Widget _field(String label, String value, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyles.rMedium16.copyWith(color: AppColor.grey600),
        ),
        const SizedBox(height: 12),
        TextFormField(
          key: ValueKey(value),
          initialValue: value,
          readOnly: true,
          obscureText: isPassword,
          style: TextStyles.pRegular16.copyWith(
            fontSize: 14,
            color: AppColor.grey900,
          ),
          decoration: InputDecoration(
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
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    void unavailable() {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This option is not available yet.')),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _field('Your Name', name),
        const SizedBox(height: 14),
        _field('Email Address', email),
        const SizedBox(height: 30),
        _field('Password', '12345678', isPassword: true),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: unavailable,
            child: Text(
              'Recovery Password',
              style: TextStyles.pRegular16.copyWith(
                fontSize: 12,
                color: AppColor.grey600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        AppButton(
          text: 'Save Now',
          textStyle: TextStyles.rMedium14,
          onPressed: unavailable,
        ),
      ],
    );
  }
}
