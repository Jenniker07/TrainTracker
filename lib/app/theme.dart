import 'package:flutter/material.dart';

import 'app_colors.dart';

ThemeData buildLightTheme() {
  const colors = AppColors.light;
  final colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF0071B8),
    brightness: Brightness.light,
  ).copyWith(
    surface: colors.surface,
    onSurface: colors.text,
    outline: colors.line,
    outlineVariant: colors.line2,
  );

  return ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    scaffoldBackgroundColor: colors.bg,
    canvasColor: colors.bg,
    colorScheme: colorScheme,
    dividerColor: colors.line2,
    appBarTheme: AppBarTheme(
      backgroundColor: colors.bg,
      foregroundColor: colors.text,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    extensions: const [colors],
  );
}

ThemeData buildDarkTheme() {
  const colors = AppColors.dark;
  final colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF4DA6FF),
    brightness: Brightness.dark,
  ).copyWith(
    surface: colors.surface,
    onSurface: colors.text,
    outline: colors.line,
    outlineVariant: colors.line2,
  );

  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: colors.bg,
    canvasColor: colors.bg,
    colorScheme: colorScheme,
    dividerColor: colors.line2,
    appBarTheme: AppBarTheme(
      backgroundColor: colors.bg,
      foregroundColor: colors.text,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    extensions: const [colors],
  );
}
