import 'package:flutter/material.dart';

import '../../../core/widget/custom_back_button.dart';
import 'auth_header.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.formKey,
    required this.title,
    required this.children,
    required this.footer,
    this.onBack,
    this.isLoading = false,
  });

  final GlobalKey<FormState> formKey;
  final String title;
  final List<Widget> children;
  final Widget footer;
  final VoidCallback? onBack;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isLoading,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: SizedBox(
              width: 430,
              child: AbsorbPointer(
                absorbing: isLoading,
                child: Form(
                  key: formKey,
                  child: AutofillGroup(
                    child: CustomScrollView(
                      slivers: [
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                          sliver: SliverList.list(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: CustomBackButton(onPressed: onBack),
                              ),
                              const SizedBox(height: 8),
                              AuthHeader(title: title),
                              const SizedBox(height: 29),
                              ...children,
                            ],
                          ),
                        ),
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: footer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
