import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color spotifyGreen = Color(0xFF1DB954);
  static const Color darkBackground = Color(0xFF121212);
  static const Color cardBackground = Color(0xFF1E1E1E);
  
  // Text Colors
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB3B3B3);
  static const Color textTertiary = Color(0xFF737373);
  
  // UI Element Colors
  static const Color divider = Color(0xFF282828);
  static const Color error = Colors.red;
  static const Color success = Color(0xFF1DB954);
  
  // Accent Colors
  static const Color accentLight = Color(0xFF1ED760);
  static const Color accentDark = Color(0xFF169C46);
  
  // Opacity Variations
  static Color spotifyGreenLight = spotifyGreen.withOpacity(0.2);
  static Color cardBackgroundElevated = const Color(0xFF282828);
  
  // Gradient
  static LinearGradient primaryGradient = const LinearGradient(
    colors: [spotifyGreen, accentDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}