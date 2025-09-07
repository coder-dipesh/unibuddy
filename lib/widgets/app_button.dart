// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';

enum AppButtonVariant { primary, secondary } // keep it simple for auth

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final EdgeInsets padding;
  final double radius;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.padding = const EdgeInsets.symmetric(vertical: 14),
    this.radius = AppRadii.l,
  });

  @override
  Widget build(BuildContext context) {
    final bg = switch (variant) {
      AppButtonVariant.primary => AppColors.primary,
      AppButtonVariant.secondary => AppColors.surface,
    };
    final fg = switch (variant) {
      AppButtonVariant.primary => CupertinoColors.white,
      AppButtonVariant.secondary => AppColors.text,
    };

    return CupertinoButton(
      onPressed: onPressed,
      padding: EdgeInsets.zero,
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: onPressed == null ? bg.withOpacity(.5) : bg,
          borderRadius: BorderRadius.circular(radius),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: fg,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
