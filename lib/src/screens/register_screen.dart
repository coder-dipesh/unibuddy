import 'package:flutter/cupertino.dart';
import 'package:unibuddy/widgets/app_button.dart';
import 'package:unibuddy/widgets/app_section.dart';
import 'package:unibuddy/widgets/app_text_field.dart';
import '../app_router.dart';
import '../theme/app_tokens.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool obscure = true;

  void _success() => showCupertinoDialog(
    context: context,
    builder: (_) => const _SuccessDialog(),
  );

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);

    return CupertinoPageScaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.lg,
            AppSpace.lg,
            AppSpace.lg,
            AppSpace.lg,
          ),
          children: [
            const _RoundedHeader(),
            const SizedBox(height: AppSpace.lg),
            const Text(
              'Register',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpace.xs),
            const Text(
              'To access our comprehensive feature,\nplease click here right away.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted),
            ),
            const SizedBox(height: AppSpace.lg),

            // Avatar + edit
            Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 108,
                    height: 108,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceAlt,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      CupertinoIcons.person_alt_circle_fill,
                      size: 96,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Positioned(
                    right: -4,
                    bottom: -4,
                    child: CupertinoButton(
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      minimumSize: Size(36, 36),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          CupertinoIcons.pencil,
                          size: 18,
                          color: CupertinoColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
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

            const AppFieldLabel('Phone Number'),
            const SizedBox(height: AppSpace.xs),
            AppTextField(
              controller: phoneCtrl,
              placeholder: 'Your Phone',
              keyboardType: TextInputType.phone,
              autofillHints: const [AutofillHints.telephoneNumber],
            ),
            const SizedBox(height: AppSpace.lg),

            const AppFieldLabel('Password'),
            const SizedBox(height: AppSpace.xs),
            AppTextField(
              controller: passCtrl,
              placeholder: 'Your Password',
              obscureText: obscure,
              autofillHints: const [AutofillHints.newPassword],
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

            AppButton(
              label: 'Login',
              onPressed: _success,
            ), // matches your mock label
            const SizedBox(height: AppSpace.md),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Joined us befor?',
                  style: TextStyle(color: AppColors.textMuted),
                ),
                const SizedBox(width: 4),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, AppRouter.login),
                  child: Text(
                    'Sign In',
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

class _RoundedHeader extends StatelessWidget {
  const _RoundedHeader();
  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 10 / 3.2,
    child: Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1E2A44), AppColors.bg],
        ),
      ),
      child: const Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.dotInactive,
            borderRadius: BorderRadius.all(Radius.circular(999)),
          ),
          child: SizedBox(width: 64, height: 6),
        ),
      ),
    ),
  );
}

class _SuccessDialog extends StatelessWidget {
  const _SuccessDialog();
  @override
  Widget build(BuildContext context) => CupertinoAlertDialog(
    title: const Text('Success Register!'),
    content: const Padding(
      padding: EdgeInsets.only(top: AppSpace.xs),
      child: Text("Are you intending to continue to the home's entrance?"),
    ),
    actions: [
      CupertinoDialogAction(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      CupertinoDialogAction(
        isDefaultAction: true,
        onPressed: () {
          Navigator.pop(context);
          Navigator.pushReplacementNamed(context, AppRouter.home);
        },
        child: const Text('Next'),
      ),
    ],
  );
}
