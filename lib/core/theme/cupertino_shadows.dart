import 'package:flutter/cupertino.dart';

/// iOS-style shadow definitions following Human Interface Guidelines
/// Provides subtle shadows (not Material elevation) with proper iOS opacity values
class CupertinoAppShadows {
  // Private constructor to prevent instantiation
  CupertinoAppShadows._();

  // ============================================================================
  // SHADOW DEFINITIONS (iOS Style - Subtle)
  // ============================================================================

  /// Subtle shadow - offset (0, 1), blur 3, spread 0, opacity 0.1
  static List<BoxShadow> get subtle => [
        BoxShadow(
          color: CupertinoColors.black.withOpacity(0.1),
          offset: const Offset(0, 1),
          blurRadius: 3,
          spreadRadius: 0,
        ),
      ];

  /// Light shadow - offset (0, 2), blur 8, spread 0, opacity 0.1
  static List<BoxShadow> get light => [
        BoxShadow(
          color: CupertinoColors.black.withOpacity(0.1),
          offset: const Offset(0, 2),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ];

  /// Medium shadow - offset (0, 4), blur 12, spread 0, opacity 0.15
  static List<BoxShadow> get medium => [
        BoxShadow(
          color: CupertinoColors.black.withOpacity(0.15),
          offset: const Offset(0, 4),
          blurRadius: 12,
          spreadRadius: 0,
        ),
      ];

  /// Heavy shadow - offset (0, 8), blur 16, spread 0, opacity 0.2
  static List<BoxShadow> get heavy => [
        BoxShadow(
          color: CupertinoColors.black.withOpacity(0.2),
          offset: const Offset(0, 8),
          blurRadius: 16,
          spreadRadius: 0,
        ),
      ];

  // ============================================================================
  // CUSTOM SHADOW HELPERS
  // ============================================================================

  /// Create a custom shadow with specified parameters
  static List<BoxShadow> custom({
    required double offsetY,
    required double blurRadius,
    double opacity = 0.1,
    double spreadRadius = 0,
    Color? color,
  }) {
    return [
      BoxShadow(
        color: (color ?? CupertinoColors.black).withOpacity(opacity),
        offset: Offset(0, offsetY),
        blurRadius: blurRadius,
        spreadRadius: spreadRadius,
      ),
    ];
  }

  /// Card shadow - subtle shadow for cards
  static List<BoxShadow> get cardShadow => subtle;

  /// Button shadow - light shadow for elevated buttons
  static List<BoxShadow> get buttonShadow => light;

  /// Modal shadow - medium shadow for modals and dialogs
  static List<BoxShadow> get modalShadow => medium;

  /// Navigation shadow - subtle shadow for navigation bars
  static List<BoxShadow> get navigationShadow => subtle;

  // ============================================================================
  // BLUR EFFECT CONFIGURATIONS (iOS-only)
  // ============================================================================

  /// Light blur - sigmaX 10, sigmaY 10
  static const double blurLight = 10.0;

  /// Medium blur - sigmaX 20, sigmaY 20
  static const double blurMedium = 20.0;

  /// Heavy blur - sigmaX 30, sigmaY 30
  static const double blurHeavy = 30.0;

  // ============================================================================
  // ELEVATION HELPERS (for compatibility, but using iOS shadows)
  // ============================================================================

  /// Get shadow based on elevation level (iOS style)
  /// Note: iOS doesn't use Material elevation, but this provides compatibility
  static List<BoxShadow> fromElevation(int elevation) {
    switch (elevation) {
      case 0:
        return [];
      case 1:
        return subtle;
      case 2:
        return light;
      case 3:
      case 4:
        return medium;
      default:
        return heavy;
    }
  }

  // ============================================================================
  // DARK MODE SHADOW ADJUSTMENTS
  // ============================================================================

  /// Get shadow adjusted for dark mode (lighter shadows)
  static List<BoxShadow> forDarkMode(List<BoxShadow> baseShadows) {
    return baseShadows.map((shadow) {
      return BoxShadow(
        color: shadow.color.withOpacity(shadow.color.opacity * 0.5),
        offset: shadow.offset,
        blurRadius: shadow.blurRadius,
        spreadRadius: shadow.spreadRadius,
      );
    }).toList();
  }

  /// Subtle shadow for dark mode
  static List<BoxShadow> get subtleDark => forDarkMode(subtle);

  /// Light shadow for dark mode
  static List<BoxShadow> get lightDark => forDarkMode(light);

  /// Medium shadow for dark mode
  static List<BoxShadow> get mediumDark => forDarkMode(medium);

  /// Heavy shadow for dark mode
  static List<BoxShadow> get heavyDark => forDarkMode(heavy);
}

