import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Colors - Egyptian Green (Trust, Growth)
  static const Color primary = Color(0xFF2E7D32);
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF1B5E20);

  // Secondary - Amber (Energy, Warmth)
  static const Color secondary = Color(0xFFFF6F00);
  static const Color secondaryLight = Color(0xFFFFA040);

  // Background Colors
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color backgroundDark = Color(0xFF121212);

  // Surface Colors
  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = Color(0xFF1E1E1E);

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF212121);
  static const Color textSecondaryLight = Color(0xFF757575);
  static const Color textPrimaryDark = Color(0xFFE0E0E0);
  static const Color textSecondaryDark = Color(0xFF9E9E9E);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // Transportation Type Colors
  static const Color microbus = Color(0xFFFF9800);    // Orange
  static const Color bus = Color(0xFF4CAF50);         // Green
  static const Color metro = Color(0xFF2196F3);       // Blue
  static const Color tram = Color(0xFF9C27B0);        // Purple
  static const Color tukTuk = Color(0xFFFFEB3B);      // Yellow
  static const Color walking = Color(0xFF00BCD4);     // Cyan

  // Map Marker Colors
  static const Color currentLocation = Color(0xFF2196F3);
  static const Color destination = Color(0xFFF44336);
  static const Color stopMarker = Color(0xFF4CAF50);
  static const Color transferPoint = Color(0xFFFF9800);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
