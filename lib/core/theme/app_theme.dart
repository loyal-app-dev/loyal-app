import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color accentCoral = Color(0xFFFF7F50);
  static const Color accentGold = Color(0xFFFFD700);
  static const Color accentPurple = Color(0xFF9C27B0);

  static const Color backgroundCream = Color(0xFFFDFBF7);
  static const Color borderLight = Color(0xFFE0E0E0);

  static const Color darkText = Color(0xFF212121);
  static const Color mutedText = Color(0xFF757575);

  static const Color softCoralBg = Color(0xFFFFEBE6);
  static const Color softGoldBg = Color(0xFFFFF9C4);
  static const Color softGreenBg = Color(0xFFE8F5E9);
  static const Color softPurpleBg = Color(0xFFF3E5F5);

  static final ThemeData lightTheme = ThemeData(
    primaryColor: primaryGreen,
    scaffoldBackgroundColor: backgroundCream,
    colorScheme: ColorScheme.fromSeed(seedColor: primaryGreen),
    useMaterial3: true,
  );
}
