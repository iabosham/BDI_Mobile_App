import 'package:flutter/material.dart';

class AppColors {
  // Primary Brand Colors - Based on BDI brand identity
  static const Color primary = Color(0xFF1E40AF); // Blue
  static const Color secondary = Color(0xFF059669); // Green
  static const Color accent = Color(0xFFFBBF24); // Yellow

  // Background Colors - Flat design approach
  static const Color background = Color(0xFFFFFFFF); // Pure white
  static const Color surface = Color(0xFFFAFAFA); // Light gray
  static const Color card = Color(0xFFFFFFFF); // White cards

  // Text Colors
  static const Color textPrimary = Color(0xFF1F2937); // Dark gray
  static const Color textSecondary = Color(0xFF6B7280); // Medium gray
  static const Color textTertiary = Color(0xFF9CA3AF); // Light gray
  static const Color textOnPrimary = Color(0xFFFFFFFF); // White text

  // Status Colors
  static const Color success = Color(0xFF10B981); // Green
  static const Color warning = Color(0xFFF59E0B); // Orange
  static const Color error = Color(0xFFDC2626); // Red
  static const Color info = Color(0xFF3B82F6); // Blue

  // Interactive Colors
  static const Color buttonPrimary = primary;
  static const Color buttonSecondary = Color(0xFFF3F4F6);
  static const Color buttonDisabled = Color(0xFFE5E7EB);

  // Border Colors
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFF3F4F6);
  static const Color borderDark = Color(0xFFD1D5DB);

  // Shadow Colors (minimal for flat design)
  static const Color shadow = Color(0x0F000000); // Very light shadow

  // Overlay Colors
  static const Color overlay = Color(0x80000000); // 50% black
  static const Color overlayLight = Color(0x40000000); // 25% black

  // Input Colors
  static const Color inputBackground = Color(0xFFFAFAFA);
  static const Color inputBorder = Color(0xFFE5E7EB);
  static const Color inputFocused = primary;

  // Language Toggle Colors
  static const Color toggleActive = primary;
  static const Color toggleInactive = Color(0xFFE5E7EB);
  static const Color toggleBackground = Color(0xFFF3F4F6);

  // Gradients (subtle for flat design)
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF1D4ED8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [background, surface],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Helper methods
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }

  static Color darken(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  static Color lighten(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }
}