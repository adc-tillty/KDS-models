import 'package:flutter/material.dart';

class KdsColors {
  const KdsColors._();

  static const Color timerNormal = Color(0xFF4CAF50);
  static const Color timerWarning = Color(0xFFFFC107);
  static const Color timerCritical = Color(0xFFF44336);

  static const Color badgeDineIn = Color(0xFF42A5F5);
  static const Color badgeTakeaway = Color(0xFFFF7043);
  static const Color badgeDelivery = Color(0xFFAB47BC);

  static const Color surface = Color(0xFF1E1E1E);
  static const Color background = Color(0xFF121212);
  static const Color card = Color(0xFF2C2C2C);
}

class KdsTheme {
  const KdsTheme._();

  static ThemeData darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: KdsColors.background,
      colorScheme: const ColorScheme.dark(
        surface: KdsColors.surface,
        primary: KdsColors.timerNormal,
        error: KdsColors.timerCritical,
      ),
      cardTheme: const CardThemeData(
        color: KdsColors.card,
        elevation: 2,
        margin: EdgeInsets.all(4),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        bodyLarge: TextStyle(
          fontSize: 18,
          color: Colors.white,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: Colors.white70,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: KdsColors.surface,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: KdsColors.surface,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
