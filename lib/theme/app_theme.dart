import 'package:flutter/material.dart';

class FxColors {
  static const emerald = Color(0xFF065F46);
  static const leaf = Color(0xFF10B981);
  static const mist = Color(0xFFECFDF5);
  static const ink = Color(0xFF064E3B);
  static const muted = Color(0xFF6B7280);
  static const gold = Color(0xFFFBBF24);
}

ThemeData buildFxTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: FxColors.emerald,
      brightness: Brightness.light,
      primary: FxColors.emerald,
      onPrimary: Colors.white,
      secondary: FxColors.gold,
      surface: FxColors.mist,
    ),
    scaffoldBackgroundColor: FxColors.mist,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: FxColors.emerald,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: FxColors.emerald,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      ),
    ),
  );
}
