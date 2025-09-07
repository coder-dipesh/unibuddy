// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../icons/app_icons.dart';

class AppInput extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool filled;
  final bool enabled;
  final IconData? prefixIcon;

  const AppInput({
    super.key,
    required this.hintText,
    this.controller,
    this.filled = true,
    this.enabled = true,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return TextField(
      enabled: enabled,
      controller: controller,
      decoration:
          InputDecoration(
            prefixIcon: Icon(prefixIcon ?? AppIcons.search),
            hintText: hintText,
            filled: filled,
            suffixIcon: IconButton(
              icon: const Icon(AppIcons.filter),
              onPressed: enabled ? () {} : null,
              tooltip: "Filter",
            ),
          ).copyWith(
            // disabled styling
            fillColor: enabled
                ? null
                : scheme.surfaceContainerHighest.withOpacity(.6),
          ),
    );
  }
}
