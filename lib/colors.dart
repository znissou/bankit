import 'package:flutter/material.dart';

abstract class AppColors {
  // ============================================
  // PRIMARY & BRAND COLORS
  // ============================================
  static const Color primary = Color(0xFF4F46E5);
  static const Color primaryLight = Color(0xFF6366F1);
  static const Color primaryDark = Color(0xFF3730A3);

  // For dark mode - lighter, more visible
  static const Color primaryDarkMode = Color(0xFF818CF8);
  static const Color primaryDarkModeLight = Color(0xFFA5B4FC);

  // ============================================
  // SECONDARY & ACCENT COLORS
  // ============================================
  static const Color secondary = Color(0xFFEC4899);
  static const Color secondaryDark = Color(0xFFDB2777);
  static const Color secondaryDarkMode = Color(0xFFF9A8D4);

  static const Color accent = Color(0xFF10B981);
  static const Color accentDark = Color(0xFF059669);
  static const Color accentDarkMode = Color(0xFF34D399);

  static const Color gold = Color(0xFFFBBF24);
  static const Color goldDark = Color(0xFFF59E0B);

  // ============================================
  // NAVIGATION BAR COLORS
  // ============================================
  static const Color navHome = Color(0xFF4F46E5);
  static const Color navServices = Color(0xFFEC4899);
  static const Color navMap = Color(0xFF10B981);
  static const Color navProfile = Color(0xFF06B6D4);

  // ============================================
  // BACKGROUND & SURFACE - LIGHT MODE
  // ============================================
  static const Color lightBackground = Color(0xFFF5F5F5);
  static const Color lightSurface = Colors.white;
  static const Color lightCard = Colors.white;
  static const Color lightElevated = Color(0xFFFAFAFA);

  // ============================================
  // BACKGROUND & SURFACE - DARK MODE
  // ============================================
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkCard = Color(0xFF1E293B);
  static const Color darkElevated = Color(0xFF334155);

  // ============================================
  // TEXT COLORS - LIGHT MODE
  // ============================================
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF64748B);
  static const Color lightTextTertiary = Color(0xFF94A3B8);
  static const Color lightTextDisabled = Color(0xFFCBD5E1);

  // ============================================
  // TEXT COLORS - DARK MODE
  // ============================================
  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFFCBD5E1);
  static const Color darkTextTertiary = Color(0xFF94A3B8);
  static const Color darkTextDisabled = Color(0xFF475569);

  // ============================================
  // CARD GRADIENT COLORS
  // ============================================
  // Dark Slate Gradient (Primary Card)
  static const Color cardGradientDarkStart = Color(0xFF1E293B);
  static const Color cardGradientDarkEnd = Color(0xFF0F172A);

  // Indigo Gradient (Secondary Card)
  static const Color cardGradientIndigoStart = Color(0xFF4F46E5);
  static const Color cardGradientIndigoEnd = Color(0xFF3730A3);

  // Chip Colors
  static const Color chipBackground = Color(0xFFE2E8F0);
  static const Color chipGradientStart = Color(0xFFF1F5F9);
  static const Color chipGradientEnd = Color(0xFFCBD5E1);

  // ============================================
  // STATUS COLORS - LIGHT MODE
  // ============================================
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color success = Color(0xFF10B981);
  static const Color successDark = Color(0xFF059669);

  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color error = Color(0xFFEF4444);
  static const Color errorDark = Color(0xFFDC2626);

  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningDark = Color(0xFFD97706);

  static const Color infoLight = Color(0xFFE3F2FD);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoDark = Color(0xFF2563EB);

  // ============================================
  // STATUS COLORS - DARK MODE
  // ============================================
  static const Color successDarkModeLight = Color(0xFF1B5E20);
  static const Color successDarkMode = Color(0xFF34D399);
  static const Color successDarkModeBright = Color(0xFF6EE7B7);

  static const Color errorDarkModeLight = Color(0xFF7F1D1D);
  static const Color errorDarkMode = Color(0xFFF87171);
  static const Color errorDarkModeBright = Color(0xFFFCA5A5);

  static const Color warningDarkModeLight = Color(0xFF78350F);
  static const Color warningDarkMode = Color(0xFFFBBF24);
  static const Color warningDarkModeBright = Color(0xFFFCD34D);

  // ============================================
  // UTILITY COLORS (SERVICE ICONS)
  // ============================================
  static const Color electricity = Color(0xFFFBBF24);
  static const Color water = Color(0xFF3B82F6);
  static const Color gas = Color(0xFFF97316);
  static const Color internet = Color(0xFFA855F7);
  static const Color government = Color(0xFF14B8A6);

  // ============================================
  // BORDER & DIVIDER COLORS
  // ============================================
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color borderDark = Color(0xFF334155);
  static const Color dividerLight = Color(0xFFE2E8F0);
  static const Color dividerDark = Color(0xFF334155);

  // ============================================
  // OVERLAY & SHADOW COLORS
  // ============================================
  static Color overlayLight(double opacity) =>
      Colors.black.withOpacity(opacity);
  static Color overlayDark(double opacity) => Colors.white.withOpacity(opacity);

  static const Color shadowLight = Color(0x0F000000);
  static const Color shadowDark = Color(0x33000000);

  // ============================================
  // VERIFICATION & BADGE COLORS
  // ============================================
  static const Color verifiedBackground = Color(0xFFE8F5E9);
  static const Color verifiedBorder = Color(0xFFA5D6A7);
  static const Color verified = Color(0xFF388E3C);

  static const Color verifiedDarkBackground = Color(0xFF1B5E20);
  static const Color verifiedDarkBorder = Color(0xFF43A047);
  static const Color verifiedDark = Color(0xFF81C784);
}
