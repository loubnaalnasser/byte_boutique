import 'package:flutter/material.dart';

import '../../../widget/auth_footer.dart';
import '../../../widget/auth_form_fields.dart';
import '../../../widget/auth_scaffold.dart';

typedef RegisterHandler = Future<bool> Function({
  required String name,
  required String email,
  required String password,
});

class RegisterPage extends StatefulWidget {
  const RegisterPage({
    super.key,
    this.onRegister,
    this.onGoogle,
    this.onLogin,
    this.onBack,
    this.onRegistered,
  });

  final RegisterHandler? onRegister;
  final VoidCallback? onGoogle;
  final VoidCallback? onLogin;
  final VoidCallback? onBack;
  final VoidCallback? onRegistered;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() => Navigator.maybePop(context);

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _register() async {
    if (_loading || !(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    final submit = widget.onRegister;
    if (submit == null) {
      _message('Registration is not connected yet.');
      return;
    }

    setState(() => _loading = true);
    var success = false;
    try {
      success = await submit(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );
    } catch (error) {
      debugPrint('Registration failed: ${error.runtimeType}');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
    if (!mounted) return;
    if (!success) {
      _message('Unable to register. Please try again.');
      return;
    }
    passwordController.clear();
    (widget.onRegistered ?? widget.onLogin ?? _login)();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Register Account',
      formKey: _formKey,
      onBack: widget.onBack,
      isLoading: _loading,
      footer: AuthFooter(
        question: 'Already Have Account?',
        action: 'Log In',
        onTap: widget.onLogin ?? _login,
      ),
      children: [
        AuthFormFields(
          nameController: nameController,
          identifierController: emailController,
          passwordController: passwordController,
          onSubmit: _register,
          isLoading: _loading,
          onGoogle: widget.onGoogle,
        ),
      ],
    );
  }
}
