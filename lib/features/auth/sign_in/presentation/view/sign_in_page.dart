import 'package:flutter/material.dart';
import '../../../../../core/services/auth_service.dart';
import '../../../data/model/login_model.dart';
import '../../../widget/auth_footer.dart';
import '../../../widget/auth_scaffold.dart';
import '../../../widget/auth_form_fields.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({
    super.key,
    required this.onSignedIn,
    this.onRegister,
    this.onRecovery,
    this.onGoogle,
    this.onBack,
    this.authService,
  });

  final ValueChanged<LoginModel> onSignedIn;
  final VoidCallback? onRegister;
  final VoidCallback? onRecovery;
  final VoidCallback? onGoogle;
  final VoidCallback? onBack;
  final AuthService? authService;

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  late final _service = widget.authService ?? AuthService();
  bool _loading = false;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _unavailable() => _message('This option is not available yet.');

  Future<void> _login() async {
    if (_loading || !(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);
    LoginModel? user;
    try {
      user = await _service.login(
        username: usernameController.text,
        password: passwordController.text,
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
    if (!mounted) return;
    if (user == null) {
      _message('Unable to sign in. Check your details and try again.');
      return;
    }
    passwordController.clear();
    widget.onSignedIn(user);
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Hello Again!',
      formKey: _formKey,
      onBack: widget.onBack,
      isLoading: _loading,
      footer: AuthFooter(
        question: 'New User?',
        action: 'Create Account',
        onTap: widget.onRegister ?? _unavailable,
      ),
      children: [
        AuthFormFields(
          identifierController: usernameController,
          passwordController: passwordController,
          onSubmit: _login,
          isLoading: _loading,
          onRecovery: widget.onRecovery,
          onGoogle: widget.onGoogle,
        ),
      ],
    );
  }
}
