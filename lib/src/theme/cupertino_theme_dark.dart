import 'package:flutter/cupertino.dart';
import 'app_tokens.dart';

final kCupertinoDarkTheme = CupertinoThemeData(
  brightness: Brightness.dark,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.bg,
  barBackgroundColor: AppColors.surface,
  textTheme: const CupertinoTextThemeData(
    textStyle: TextStyle(fontSize: 17, color: AppColors.text),
    navTitleTextStyle: TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w600,
      color: AppColors.text,
    ),
    navLargeTitleTextStyle: TextStyle(
      fontSize: 34,
      fontWeight: FontWeight.w700,
      color: AppColors.text,
    ),
    actionTextStyle: TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w600,
      color: AppColors.primary,
    ),
    tabLabelTextStyle: TextStyle(fontSize: 12, color: AppColors.textMuted),
  ),
);
