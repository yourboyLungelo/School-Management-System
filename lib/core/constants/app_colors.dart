import 'package:flutter/material.dart';

class AppColors {
  // Primary Brand Colors
  static const Color primary = Color(0xFF0047AB); // Royal Blue
  static const Color secondary = Color(0xFF00A86B); // Jade Green
  static const Color accent = Color(0xFFFFD700); // Gold
  
  // Neutral Colors
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  
  // Security/Status Colors
  static const Color error = Color(0xFFE11D48);
  static const Color success = Color(0xFF059669);
  static const Color warning = Color(0xFFD97706);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0047AB), Color(0xFF002E6E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
