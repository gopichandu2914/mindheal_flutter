import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─────────────────────────────────────────────────────────────────────
// App Colors
// ─────────────────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  static const Color bg     = Color(0xFF080C14);
  static const Color card   = Color(0xFF131B2E);
  static const Color card2  = Color(0xFF1A2540);
  static const Color border = Color(0x1F63B3ED);

  static const Color blue   = Color(0xFF3B82F6);
  static const Color blue2  = Color(0xFF60A5FA);
  static const Color indigo = Color(0xFF6366F1);
  static const Color teal   = Color(0xFF14B8A6);
  static const Color purple = Color(0xFF8B5CF6);
  static const Color rose   = Color(0xFFF43F5E);
  static const Color amber  = Color(0xFFF59E0B);
  static const Color green  = Color(0xFF10B981);
  static const Color orange = Color(0xFFF97316);
  static const Color cyan   = Color(0xFF06B6D4);

  static const Color text   = Color(0xFFE2E8F0);
  static const Color muted  = Color(0xFF64748B);
  static const Color muted2 = Color(0xFF94A3B8);
}

// ─────────────────────────────────────────────────────────────────────
// App Theme
// ─────────────────────────────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.blue,
        secondary: AppColors.indigo,
        surface: AppColors.card,
      ),
      textTheme: GoogleFonts.outfitTextTheme(
        const TextTheme(
          bodyLarge:   TextStyle(color: AppColors.text),
          bodyMedium:  TextStyle(color: AppColors.muted2),
          displayLarge:TextStyle(color: AppColors.text, fontWeight: FontWeight.w800),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }
}
