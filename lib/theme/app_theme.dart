import 'package:flutter/material.dart';

class AppTheme {
  static const orange = Color(0xFFAD360E);
  static const cream = Color(0xFFFFF8F0);
  static const charcoal = Color(0xFF25211F);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: orange,
        primary: orange,
        onPrimary: Colors.white,
        surface: Colors.white,
        onSurface: charcoal,
      ),
      scaffoldBackgroundColor: cream,
      appBarTheme: const AppBarTheme(
        backgroundColor: cream,
        foregroundColor: charcoal,
      ),
    );
  }
}
