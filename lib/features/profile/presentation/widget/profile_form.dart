import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../core/widget/app_button.dart';
import '../../../../core/widget/custom_text_field.dart';
import '../../../../core/widget/password_field.dart';


class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key, required this.name, required this.email});

  final String name;
  final String email;

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  late final _name = TextEditingController(text: widget.name);
  late final _email = TextEditingController(text: widget.email);
  final _password = TextEditingController();

  @override
  void didUpdateWidget(ProfileForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.name != widget.name) _name.text = widget.name;
    if (oldWidget.email != widget.email) _email.text = widget.email;
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _unavailable() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
          const SnackBar(content: Text('This option is not available yet.')));
  }

  @override
  Widget build(BuildContext context) {
    final label = TextStyles.rMedium16.copyWith(
      color: AppColor.grey600,
      height: 1.25,
      letterSpacing: 0,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextField(
          controller: _name,
          label: 'Your Name',
          labelStyle: label,
          readOnly: true,
        ),
        SizedBox(height: 12.h),
        CustomTextField(
          controller: _email,
          label: 'Email Address',
          labelStyle: label,
          readOnly: true,
        ),
        SizedBox(height: 30.h),
        PasswordField(
          controller: _password,
          labelStyle: label,
          readOnly: true,
          onRecovery: _unavailable,
        ),
        SizedBox(height: 6.h),
        AppButton(
            text: 'Save Now',
            textStyle: TextStyles.rMedium14,
            onPressed: _unavailable),
      ],
    );
  }
}
