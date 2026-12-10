import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'theme.dart';

final class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.violet,
      onPrimary: AppColors.white,
      primaryContainer: AppColors.lavender,
      onPrimaryContainer: AppColors.violet,
      secondary: AppColors.violet,
      onSecondary: AppColors.white,
      secondaryContainer: AppColors.lavender,
      onSecondaryContainer: AppColors.violet,
      error: Color(0xffBA1A1A),
      onError: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.muted,
      outline: AppColors.border,
      outlineVariant: AppColors.border,
      inverseSurface: AppColors.inStudio,
      onInverseSurface: AppColors.white,
    );

    final base = GoogleFonts.lexendDecaTextTheme().apply(
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: base.copyWith(
        headlineLarge: base.headlineLarge?.copyWith(
          fontSize: 34,
          fontWeight: FontWeight.w800,
          height: 1.1,
        ),
        titleMedium: base.titleMedium?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        bodyMedium: base.bodyMedium?.copyWith(fontSize: 14),
        labelSmall: base.labelSmall?.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
      // cardTheme: CardThemeData(
      //   color: AppColors.white,
      //   elevation: 0,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(14),
      //     side: const BorderSide(color: AppColors.border),
      //   ),
      // ),
      // filledButtonTheme: FilledButtonThemeData(
      //   style: FilledButton.styleFrom(
      //     minimumSize: const Size.fromHeight(52),
      //     shape: RoundedRectangleBorder(
      //       borderRadius: BorderRadius.circular(16),
      //     ),
      //     textStyle: const TextStyle(fontWeight: FontWeight.w700),
      //   ),
      // ),
      // navigationBarTheme: const NavigationBarThemeData(
      //   backgroundColor: AppColors.white,
      //   indicatorColor: AppColors.lavender,
      // ),
    );
  }
}
