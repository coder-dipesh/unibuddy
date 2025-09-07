// import 'package:flutter/material.dart';
// import 'app_colors.dart';
// import 'app_typography.dart';

// class AppTheme {
//   static ThemeData _base(ColorScheme scheme) {
//     return ThemeData(
//       useMaterial3: true,
//       colorScheme: scheme,
//       scaffoldBackgroundColor: scheme.surface,
//       textTheme: AppTypography.textTheme(scheme.brightness),
//       appBarTheme: AppBarTheme(
//         backgroundColor: scheme.surface,
//         foregroundColor: scheme.onSurface,
//         elevation: 0,
//         centerTitle: false,
//       ),
//       cardTheme: CardThemeData(
//         color: scheme.surface,
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//           side: BorderSide(color: scheme.outlineVariant),
//         ),
//       ),
//       inputDecorationTheme: InputDecorationTheme(
//         filled: true,
//         fillColor: scheme.surfaceContainerHighest,
//         hintStyle: TextStyle(color: scheme.onSurfaceVariant),
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 14,
//           vertical: 14,
//         ),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: BorderSide(color: scheme.outlineVariant),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: BorderSide(color: scheme.primary, width: 1.4),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: BorderSide(color: scheme.outlineVariant),
//         ),
//       ),
//       chipTheme: ChipThemeData(
//         side: BorderSide(color: scheme.outlineVariant),
//         backgroundColor: scheme.surfaceContainerHighest,
//         showCheckmark: false,
//         labelStyle: TextStyle(color: scheme.onSurface),
//         selectedColor: scheme.primaryContainer,
//       ),
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           elevation: 0,
//           backgroundColor: scheme.primary,
//           foregroundColor: scheme.onPrimary,
//           padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(14),
//           ),
//         ),
//       ),
//       outlinedButtonTheme: OutlinedButtonThemeData(
//         style: OutlinedButton.styleFrom(
//           foregroundColor: scheme.onSurface,
//           side: BorderSide(color: scheme.outline),
//           padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(14),
//           ),
//         ),
//       ),
//       filledButtonTheme: FilledButtonThemeData(
//         style: FilledButton.styleFrom(
//           elevation: 0,
//           backgroundColor: scheme.surfaceContainerHighest,
//           foregroundColor: scheme.onSurface,
//           padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(14),
//           ),
//         ),
//       ),
//       navigationBarTheme: NavigationBarThemeData(
//         backgroundColor: scheme.surface,
//         indicatorColor: scheme.primary.withOpacity(.15),
//         labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
//       ),
//       dividerTheme: DividerThemeData(color: scheme.outlineVariant),
//     );
//   }

//   static final dark = _base(
//     ColorScheme(
//       brightness: Brightness.dark,
//       primary: AppColors.blue,
//       onPrimary: Colors.white,
//       secondary: AppColors.green,
//       onSecondary: Colors.black,
//       error: AppColors.red,
//       onError: Colors.white,
//       surface: AppColors.surface,
//       onSurface: AppColors.text,
//       surfaceContainerHighest: AppColors.surfaceAlt,
//       onSurfaceVariant: AppColors.textMut,
//       outline: AppColors.outline,
//       outlineVariant: AppColors.outline.withOpacity(.6),
//       tertiary: const Color(0xFF9AA4B2), // for tertiary buttons etc.
//       onTertiary: Colors.black,
//       primaryContainer: const Color(0xFF29406A),
//       onPrimaryContainer: Colors.white,
//       secondaryContainer: const Color(0xFF1E3B2C),
//       onSecondaryContainer: Colors.white,
//       tertiaryContainer: const Color(0xFF2B3038),
//       onTertiaryContainer: Colors.white,
//       scrim: Colors.black,
//       shadow: Colors.black,
//       surfaceTint: AppColors.blue,
//       inverseSurface: const Color(0xFFEDF2F7),
//       onInverseSurface: Colors.black,
//       inversePrimary: const Color(0xFF2D5BE3),
//     ),
//   );

//   // kept for completeness; app runs in dark mode
//   static final light = ThemeData(
//     brightness: Brightness.light,
//     useMaterial3: true,
//   );
// }
