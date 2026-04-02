import 'package:flutter/material.dart';

class AppTheme {
  // Paleta de Cores Fintech
  static const Color myPrimaryColor = Color(0xFF00FFB2); // Menta Neon
  static const Color myBackgroundColor = Color(0xFF0D1B2A); // Azul Petróleo Escuro
  static const Color mySurfaceColor = Color(0xFF1B263B); // Indigo Escuro
  static const Color myErrorColor = Color(0xFFFF4D4D); // Vermelho Claro
  static const Color myTextColor = Colors.white;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        primary: const Color(0xFF00C78C),
        secondary: const Color(0xFF1B263B),
        surface: Colors.white,
        error: myErrorColor,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Colors.black87,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: myBackgroundColor,
      colorScheme: ColorScheme.dark(
        primary: myPrimaryColor,
        secondary: myPrimaryColor,
        surface: mySurfaceColor,
        error: myErrorColor,
        onPrimary: Colors.black, // Contraste na fonte quando bg for neon
        onSecondary: Colors.black,
        onSurface: Colors.white,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: myTextColor, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: myTextColor, fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(color: Colors.white70),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: mySurfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: myPrimaryColor, width: 2),
        ),
        labelStyle: const TextStyle(color: Colors.white70),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: myPrimaryColor,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }
}
