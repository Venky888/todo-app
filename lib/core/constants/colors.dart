import 'package:flutter/material.dart';

class AppColors {
  // Primary  Colors 
  static const Color primary = Color(0xFF6D49B8);
  static const Color primaryDark = Color(0xFF2F184B);
  static const Color primaryLight = Color(0xFFF5F4FA);

  // Secondary Colors
  static const Color secondary = Color(0xFF9B72CF); 

  // Background Colors
  static const Color background = Color(0xFFF5F4FA); 
  static const Color surface = Colors.white;

  // Border
  static const Color border = Color(0xFFE0D9F5);

  // Text Colors
  static const Color textPrimary = Color(0xFF1B1B1F);
  static const Color textSecondary = Color(0xFF6B6B7A);

  // Status Colors 
  static const Color success = Color(0xFF00B894);
  static const Color error = Color(0xFFFF7675);
  static const Color warning = Color(0xFFFDCB6E);
  static const Color info = Color(0xFF74B9FF);

  // Specific UI Colors
  static const Color deleteBackground = Color(0xFFFFE6E6);
  static const Color editBackground = Color(0xFFE6FFFA);

  // Primary Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF9B72CF),
      Color(0xFF532B88),
      Color(0xFF2F184B),
    ],
  );

  // Gradient colors list
  static const List<Color> primaryGradientColors = [
    Color(0xFF9B72CF),
    Color(0xFF532B88),
  ];
}