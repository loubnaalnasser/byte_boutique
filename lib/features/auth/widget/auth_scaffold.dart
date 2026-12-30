import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
    final safeArea = MediaQuery.viewPaddingOf(context);
    return PopScope(
      canPop: !isLoading,
      child: Scaffold(
        body: SafeArea(
          child: AbsorbPointer(
            absorbing: isLoading,
            child: Form(
              key: formKey,
              child: AutofillGroup(
                child: CustomScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        20.w,
                        (66.h - safeArea.top).clamp(0.0, 66.h).toDouble(),
                        20.w,
                        0,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: CustomBackButton(onPressed: onBack),
                            ),
                            SizedBox(height: 8.h),
                            AuthHeader(title: title),
                            SizedBox(height: 29.h),
                            ...children,
                          ],
                        ),
                      ),
                    ),
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            20.w,
                            24.h,
                            20.w,
                            (47.h - safeArea.bottom)
                                .clamp(12.0, 46.h + 12)
                                .toDouble(),
                          ),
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
    );
  }
}
