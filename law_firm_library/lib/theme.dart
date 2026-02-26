import 'package:flutter/material.dart';

class AppTheme {
  // Official Brand Colors derived from your logo
  static const Color primaryBlue = Color(0xFF0A2342);
  static const Color accentOrange = Color(0xFFE4572E);
  static const Color backgroundGray = Color(0xFFF5F7F9);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: Color.fromARGB(255, 1, 14, 29),
      onPrimary: Colors.white,
      secondary: accentOrange,
      onSecondary: Colors.white,
      error: Colors.redAccent,
      onError: Colors.white,
      surface: Colors.white,
      onSurface: primaryBlue,
    ),
    scaffoldBackgroundColor: backgroundGray,
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryBlue,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w900,
        color: Colors.white,
        letterSpacing: 1.2,
      ),
    ),

    // CHANGED: Use CardThemeData instead of CardTheme
    cardTheme: CardThemeData(
      elevation: 2,
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.withValues(alpha: 0.1)),
      ),
    ),

    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w900,
        color: primaryBlue,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: primaryBlue,
        height: 1.6,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Colors.black87,
        height: 1.5,
      ),
    ),
  );
}
