import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:unibuddy/icons/app_icons.dart';
import 'package:unibuddy/src/icons/app_svg_icon.dart';
import 'package:unibuddy/widgets/app_button.dart';
import 'package:unibuddy/widgets/app_section.dart';
import 'package:unibuddy/widgets/app_text_field.dart';
import '../app_router.dart';
import '../theme/app_tokens.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return CupertinoPageScaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.lg,
            vertical: AppSpace.lg,
          ),
          children: [
            const SizedBox(height: 40),
            const Text(
              'Welcome Back 👋',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpace.xs),
            const Text(
              "Let's get back to productivity!",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted),
            ),
            const SizedBox(height: AppSpace.xl),

            const AppFieldLabel('Email'),
            const SizedBox(height: AppSpace.xs),
            AppTextField(
              controller: emailCtrl,
              placeholder: 'Your email',
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
            ),
            const SizedBox(height: AppSpace.lg),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const AppFieldLabel('Password'),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {},
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(color: theme.primaryColor, fontSize: 14),
                  ),
                ),
              ],
            ),
            AppTextField(
              controller: passCtrl,
              placeholder: 'Your Password',
              obscureText: obscure,
              autofillHints: const [AutofillHints.password],
              suffix: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => setState(() => obscure = !obscure),
                child: const Icon(
                  CupertinoIcons.eye_slash_fill,
                  color: AppColors.textMuted,
                ),
              ),
            ),
            const SizedBox(height: AppSpace.xl),

            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.verification);
              },
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(
                    AppRadii.l,
                  ), // rounded corners
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(width: 12),
                    Text(
                      'Login with Email',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpace.md),
            const AppOrDivider(),
            const SizedBox(height: AppSpace.md),

            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.verification);
              },
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(
                    AppRadii.l,
                  ), // rounded corners
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppSvgIcon(
                      'assets/icons/apple-filled.svg',
                      size: 24,
                      color: AppColors.text,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Continue with Apple',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpace.sm),

            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.verification);
              },
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(
                    AppRadii.l,
                  ), // rounded corners
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppSvgIcon(
                      'assets/icons/google-filled.svg',
                      size: 24,
                      color: AppColors.text,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Continue with Google',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpace.lg),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'New to UniBuddy?',
                  style: TextStyle(color: AppColors.textMuted),
                ),
                const SizedBox(width: 4),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRouter.register),
                  child: Text(
                    'Register',
                    style: TextStyle(
                      color: theme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
