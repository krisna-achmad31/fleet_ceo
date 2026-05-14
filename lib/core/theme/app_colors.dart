import 'package:flutter/material.dart';

/// ============================================================
/// FLEETCORE DESIGN SYSTEM — Color Palette
/// ============================================================
///
/// Design Philosophy: "Midnight Command Center"
/// - Deep navy/charcoal backgrounds for sustained NOC viewing
/// - Cyan/Teal as primary accent (signals: IoT, connectivity, data flow)
/// - Amber/Orange for warnings & fuel indicators
/// - Semantic colors for fleet status
///
/// This palette is the SINGLE SOURCE OF TRUTH for all 3 apps:
/// 1. NOC Desktop (FleetCore Command)
/// 2. CEO Mobile (FleetCore Executive)
/// 3. Truck App (FleetCore Driver)
///
abstract final class AppColors {
  // ──────────────────────────────────────────────
  //  SURFACE & BACKGROUND (Dark Theme Foundation)
  // ──────────────────────────────────────────────
  static const Color background = Color(0xFF0A0E1A);
  static const Color surface = Color(0xFF111827);
  static const Color surfaceVariant = Color(0xFF1A2236);
  static const Color surfaceElevated = Color(0xFF1F2A40);
  static const Color surfaceBright = Color(0xFF253350);
  static const Color cardBackground = Color(0xFF151D2E);
  static const Color sidebarBackground = Color(0xFF0D1320);
  static const Color dialogBackground = Color(0xFF1A2236);

  // ──────────────────────────────────────────────
  //  PRIMARY — Cyan/Teal (IoT, Connectivity, Tech)
  // ──────────────────────────────────────────────
  static const Color primary = Color(0xFF00D4AA);
  static const Color primaryLight = Color(0xFF33DDBB);
  static const Color primaryDark = Color(0xFF00A886);
  static const Color primaryMuted = Color(0xFF00D4AA);
  static const Color primarySurface = Color(0x1A00D4AA); // 10% opacity
  static const Color primaryBorder = Color(0x3300D4AA); // 20% opacity
  static const Color primaryGlow = Color(0x6600D4AA); // 40% opacity

  // ──────────────────────────────────────────────
  //  SECONDARY — Electric Blue (AI, Intelligence)
  // ──────────────────────────────────────────────
  static const Color secondary = Color(0xFF3B82F6);
  static const Color secondaryLight = Color(0xFF60A5FA);
  static const Color secondaryDark = Color(0xFF2563EB);
  static const Color secondarySurface = Color(0x1A3B82F6);

  // ──────────────────────────────────────────────
  //  ACCENT — Violet/Purple (AI Brain, Analytics)
  // ──────────────────────────────────────────────
  static const Color accent = Color(0xFF8B5CF6);
  static const Color accentLight = Color(0xFFA78BFA);
  static const Color accentDark = Color(0xFF7C3AED);
  static const Color accentSurface = Color(0x1A8B5CF6);

  // ──────────────────────────────────────────────
  //  TEXT HIERARCHY
  // ──────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textTertiary = Color(0xFF64748B);
  static const Color textDisabled = Color(0xFF475569);
  static const Color textOnPrimary = Color(0xFF0A0E1A);
  static const Color textOnAccent = Color(0xFFFFFFFF);

  // ──────────────────────────────────────────────
  //  SEMANTIC — Fleet Status Colors
  // ──────────────────────────────────────────────
  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFF34D399);
  static const Color successSurface = Color(0x1A10B981);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFBBF24);
  static const Color warningSurface = Color(0x1AF59E0B);

  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFF87171);
  static const Color errorSurface = Color(0x1AEF4444);

  static const Color info = Color(0xFF06B6D4);
  static const Color infoLight = Color(0xFF22D3EE);
  static const Color infoSurface = Color(0x1A06B6D4);

  // ──────────────────────────────────────────────
  //  FLEET-SPECIFIC STATUS
  // ──────────────────────────────────────────────
  static const Color truckOnline = Color(0xFF10B981);
  static const Color truckMoving = Color(0xFF00D4AA);
  static const Color truckIdle = Color(0xFFF59E0B);
  static const Color truckStopped = Color(0xFF64748B);
  static const Color truckAlert = Color(0xFFEF4444);
  static const Color truckMaintenance = Color(0xFF8B5CF6);
  static const Color truckOffline = Color(0xFF374151);

  // ──────────────────────────────────────────────
  //  SENSOR DATA VISUALIZATION
  // ──────────────────────────────────────────────
  static const Color fuelGood = Color(0xFF10B981);
  static const Color fuelMedium = Color(0xFFF59E0B);
  static const Color fuelLow = Color(0xFFEF4444);

  static const Color tempNormal = Color(0xFF06B6D4);
  static const Color tempWarm = Color(0xFFF59E0B);
  static const Color tempHot = Color(0xFFEF4444);

  static const Color speedNormal = Color(0xFF10B981);
  static const Color speedFast = Color(0xFFF59E0B);
  static const Color speedDanger = Color(0xFFEF4444);

  // ──────────────────────────────────────────────
  //  CHART PALETTE (up to 8 series)
  // ──────────────────────────────────────────────
  static const List<Color> chartPalette = [
    Color(0xFF00D4AA), // primary cyan/teal
    Color(0xFF3B82F6), // electric blue
    Color(0xFF8B5CF6), // violet
    Color(0xFFF59E0B), // amber
    Color(0xFFEF4444), // red
    Color(0xFF06B6D4), // cyan
    Color(0xFFEC4899), // pink
    Color(0xFF84CC16), // lime
  ];

  // ──────────────────────────────────────────────
  //  BORDER & DIVIDER
  // ──────────────────────────────────────────────
  static const Color border = Color(0xFF1E293B);
  static const Color borderLight = Color(0xFF334155);
  static const Color divider = Color(0xFF1E293B);

  // ──────────────────────────────────────────────
  //  MAP SPECIFIC
  // ──────────────────────────────────────────────
  static const Color mapOverlay = Color(0xCC0A0E1A); // 80% opacity
  static const Color routeLine = Color(0xFF00D4AA);
  static const Color routeLineAlt = Color(0xFF3B82F6);
  static const Color geofenceFill = Color(0x1A00D4AA);
  static const Color geofenceBorder = Color(0xFF00D4AA);

  // ──────────────────────────────────────────────
  //  GRADIENTS
  // ──────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF00D4AA), Color(0xFF00A886)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient aiGradient = LinearGradient(
    colors: [Color(0xFF8B5CF6), Color(0xFF3B82F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [Color(0xFF111827), Color(0xFF0A0E1A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1A2236), Color(0xFF151D2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient alertGradient = LinearGradient(
    colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
