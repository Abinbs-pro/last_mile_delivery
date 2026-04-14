import 'package:flutter/material.dart';

class AppColors {
  // ===============================
  // BRAND COLORS
  // ===============================

  static const Color primary = Color(0xFF2962FF); // Brand Blue
  static const Color secondary = Color(0xFFFF6D00); // Delivery Orange
  static const Color accent = Color(0xFF7C4DFF); // Modern Purple

  // ===============================
  // GRADIENTS (For cards / buttons)
  // ===============================

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2962FF), Color(0xFF7C4DFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient deliveryGradient = LinearGradient(
    colors: [Color(0xFFFF6D00), Color(0xFFFF9800)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ===============================
  // STATUS COLORS
  // ===============================

  static const Color success = Color(0xFF00C853); // Delivered
  static const Color warning = Color(0xFFFFAB00); // Pending
  static const Color error = Color(0xFFD50000); // Cancelled

  // ===============================
  // LIGHT THEME
  // ===============================

  static const Color lightBackground = Color(0xFFF5F6FA);
  static const Color lightCard = Colors.white;
  static const Color lightText = Color(0xFF1A1A1A);

  // ===============================
  // DARK THEME
  // ===============================

  static const Color darkBackground = Color(0xFF121212);
  static const Color darkCard = Color(0xFF1E1E1E);
  static const Color darkText = Colors.white;

  // ===============================
  // UI COLORS
  // ===============================

  static const Color border = Color(0xFFE5E5E5);
  static const Color divider = Color(0xFFEEEEEE);
  static const Color icon = Color(0xFF616161);

  // ===============================
  // GREY
  // ===============================

  static const Color grey = Colors.grey;
  static const Color lightGrey = Color(0xFFE0E0E0);
  static const Color darkGrey = Color(0xFF757575);
}
