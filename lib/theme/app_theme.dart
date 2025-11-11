import 'package:flutter/material.dart';

class AppTheme {
  // Soft lavender background (edit to your taste)
  static const _bg = Color.fromARGB(255, 178, 154, 230);

  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: _bg,
      colorScheme: base.colorScheme.copyWith(
        primary: const Color(0xFF4A54E4),
        secondary: const Color(0xFF7B7FEA),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _bg,
        elevation: 0,
        foregroundColor: Colors.black87,
      ),
    );
  }

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: const Color(0xFF101014),
      colorScheme: base.colorScheme.copyWith(
        primary: const Color(0xFF7B7FEA),
        secondary: const Color(0xFF9FA3FF),
      ),
    );
  }
}
