// lib/core/constants/app_colors.dart

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Brand Colors (from original design)
  static const Color primary = Color(0xFF64314D);       // Dark wine/maroon
  static const Color background = Color(0xFFEAE7DE);    // Warm cream/beige
  static const Color accent = Color(0xFFEE4B2A);        // Orange-red for CTA
  static const Color gold = Color(0xFFC2C728);          // Star rating yellow

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFE0E0E0);
  static const Color darkGrey = Color(0xFF424242);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color pending = Colors.deepOrange;

  // Chip / Filter Colors
  static const Color chipSelected = Colors.orange;
  static const Color chipUnselected = Colors.red;
}
