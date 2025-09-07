import 'package:flutter/cupertino.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String placeholder;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final Widget? suffix;
  final bool obscureText;

  const AppTextField({
    super.key,
    required this.controller,
    required this.placeholder,
    this.keyboardType,
    this.autofillHints,
    this.suffix,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      controller: controller,
      placeholder: placeholder,
      keyboardType: keyboardType,
      obscureText: obscureText,
      autofillHints: autofillHints,
      padding: const EdgeInsets.all(AppSpace.md),
      suffix: suffix,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.m),
        border: Border.all(color: AppColors.outline),
      ),
    );
  }
}
