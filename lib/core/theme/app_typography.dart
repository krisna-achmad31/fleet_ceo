import 'package:flutter/material.dart';
import 'app_colors.dart';

/// ============================================================
/// FLEETCORE TYPOGRAPHY SYSTEM
/// ============================================================
///
/// Font Stack:
/// - Display/Headlines: "Exo 2" (geometric, tech-forward, great for NOC)
/// - Body/Data: "IBM Plex Sans" (engineered for data-dense dashboards)
/// - Monospace/Sensor Data: "IBM Plex Mono" (perfect for sensor readings)
///
/// Add to pubspec.yaml:
///   google_fonts: ^6.x
///
abstract final class AppTypography {
  // Font families (use Google Fonts package or load from assets)
  static const String displayFont = 'Exo 2';
  static const String bodyFont = 'IBM Plex Sans';
  static const String monoFont = 'IBM Plex Mono';

  // ──────────────────────────────────────────────
  //  DISPLAY — App titles, hero numbers
  // ──────────────────────────────────────────────
  static const TextStyle displayLarge = TextStyle(
    fontFamily: displayFont,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: displayFont,
    fontSize: 28,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    color: AppColors.textPrimary,
    height: 1.25,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: displayFont,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  // ──────────────────────────────────────────────
  //  HEADLINE — Section titles, card headers
  // ──────────────────────────────────────────────
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: displayFont,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.15,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: displayFont,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.15,
    color: AppColors.textPrimary,
    height: 1.35,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: displayFont,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.15,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  // ──────────────────────────────────────────────
  //  TITLE — Widget titles, navigation
  // ──────────────────────────────────────────────
  static const TextStyle titleLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.15,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  // ──────────────────────────────────────────────
  //  BODY — General content, descriptions
  // ──────────────────────────────────────────────
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    color: AppColors.textTertiary,
    height: 1.5,
  );

  // ──────────────────────────────────────────────
  //  LABEL — Buttons, tags, chips
  // ──────────────────────────────────────────────
  static const TextStyle labelLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: AppColors.textTertiary,
    height: 1.4,
  );

  // ──────────────────────────────────────────────
  //  SENSOR DATA — Monospace for readings
  // ──────────────────────────────────────────────
  static const TextStyle sensorLarge = TextStyle(
    fontFamily: monoFont,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.0,
    color: AppColors.primary,
    height: 1.2,
  );

  static const TextStyle sensorMedium = TextStyle(
    fontFamily: monoFont,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle sensorSmall = TextStyle(
    fontFamily: monoFont,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  static const TextStyle sensorUnit = TextStyle(
    fontFamily: monoFont,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.3,
    color: AppColors.textTertiary,
    height: 1.4,
  );

  // ──────────────────────────────────────────────
  //  KPI — Big numbers on dashboard cards
  // ──────────────────────────────────────────────
  static const TextStyle kpiValue = TextStyle(
    fontFamily: displayFont,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
    height: 1.1,
  );

  static const TextStyle kpiLabel = TextStyle(
    fontFamily: bodyFont,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.0,
    color: AppColors.textTertiary,
    height: 1.4,
  );

  static const TextStyle kpiDelta = TextStyle(
    fontFamily: monoFont,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
    color: AppColors.success,
    height: 1.4,
  );

  // ──────────────────────────────────────────────
  //  CHAT — Message bubbles
  // ──────────────────────────────────────────────
  static const TextStyle chatMessage = TextStyle(
    fontFamily: bodyFont,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.15,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle chatTimestamp = TextStyle(
    fontFamily: monoFont,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.3,
    color: AppColors.textTertiary,
    height: 1.4,
  );

  static const TextStyle chatSender = TextStyle(
    fontFamily: bodyFont,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
    color: AppColors.primary,
    height: 1.4,
  );
}
