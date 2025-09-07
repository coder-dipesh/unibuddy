import 'package:flutter/cupertino.dart';
import 'package:unibuddy/src/app_router.dart';
import 'package:unibuddy/src/screens/root_nav.dart';
import 'package:unibuddy/widgets/app_button.dart';
import '../theme/app_tokens.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});
  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final ctrls = List.generate(4, (_) => TextEditingController());

  @override
  void dispose() {
    for (final c in ctrls) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return CupertinoPageScaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.lg,
            vertical: 40,
          ),
          children: [
            const Text(
              'Verification Code',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpace.xs),
            const Text(
              'An email with the code has been sent to dipeshsiwakoti@gmail.com',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted),
            ),
            const SizedBox(height: AppSpace.xl),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(ctrls.length, (i) {
                return SizedBox(
                  width: 60,
                  child: CupertinoTextField(
                    controller: ctrls[i],
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    keyboardType: TextInputType.number,
                    padding: const EdgeInsets.all(AppSpace.md),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadii.m),
                      border: Border.all(color: AppColors.outline),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: AppSpace.xl),

            AppButton(
              label: 'Confirm Code',
              onPressed: () {
                // Handle code confirmation logic here
                Navigator.pushAndRemoveUntil(
                  context,
                  CupertinoPageRoute(builder: (_) => const RootNav()),
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: AppSpace.md),
            AppButton(
              label: 'Resend Code',
              variant: AppButtonVariant.secondary,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
