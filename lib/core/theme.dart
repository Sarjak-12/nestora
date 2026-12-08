import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFF0E1412);
  static const field = Color(0x99505456);
  static const button = Color(0xCCD9DCE0);
  static const link = Color(0xFF1DA1F2);
  static const muted = Color(0xB3FFFFFF);
}

class AppTheme {
  static ThemeData get dark {
    final base = ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
    );
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    );
    return base.copyWith(
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.field,
        hintStyle: const TextStyle(color: Colors.white),
        contentPadding: const EdgeInsets.all(24),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: Colors.white70),
        ),
      ),
    );
  }
}