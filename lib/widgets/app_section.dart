import 'package:flutter/material.dart';
import '../src/theme/app_tokens.dart';

class AppFieldLabel extends StatelessWidget {
  final String text;
  const AppFieldLabel(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
  );
}

class AppOrDivider extends StatelessWidget {
  const AppOrDivider({super.key});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Divider(color: AppColors.outline)),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpace.xs),
        child: Text(
          'or',
          style: TextStyle(color: AppColors.textMuted, fontSize: 14),
        ),
      ),
      Expanded(child: Divider(color: AppColors.outline)),
    ],
  );
}
