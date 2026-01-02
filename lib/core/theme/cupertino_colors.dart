import 'package:flutter/cupertino.dart';

/// iOS Cupertino color system following Human Interface Guidelines
/// Provides light and dark mode color schemes with iOS system colors
class CupertinoAppColors {
  // Private constructor to prevent instantiation
  CupertinoAppColors._();

  // ============================================================================
  // MINAKO BRAND COLORS (Consistent across light/dark modes)
  // ============================================================================

  /// Primary Purple - Minako brand color
  static const Color primaryPurple = Color(0xFF9C27B0);

  /// Secondary Pink - Accent and CTAs
  static const Color secondaryPink = Color(0xFFE91E63);

  /// Tertiary Teal - Interactive elements
  static const Color tertiaryTeal = Color(0xFF00BCD4);

  // ============================================================================
  // iOS SYSTEM COLORS (Adaptive - change based on theme)
  // ============================================================================

  /// Light Background - iOS systemGray6
  static const Color lightBackground = Color(0xFFF2F2F7);

  /// Dark Background - iOS systemGray1
  static const Color darkBackground = Color(0xFF1C1C1E);

  /// Card Light - White in light mode
  static const Color cardLight = Color(0xFFFFFFFF);

  /// Card Dark - iOS systemGray5 in dark mode
  static const Color cardDark = Color(0xFF2C2C2E);

  /// Text Primary Dark - Black in light mode
  static const Color textPrimaryDark = Color(0xFF000000);

  /// Text Primary Light - White in dark mode
  static const Color textPrimaryLight = Color(0xFFFFFFFF);

  /// Text Secondary - iOS systemGray (both modes)
  static const Color textSecondary = Color(0xFF8E8E93);

  /// Text Tertiary Light - iOS systemGray2 (light mode)
  static const Color textTertiaryLight = Color(0xFFC7C7CC);

  /// Text Tertiary Dark - iOS systemGray5 (dark mode)
  static const Color textTertiaryDark = Color(0xFF3A3A3C);

  // ============================================================================
  // iOS SEMANTIC COLORS
  // ============================================================================

  /// Success Green - iOS systemGreen
  static const Color successGreen = Color(0xFF34C759);

  /// Error Red - iOS systemRed
  static const Color errorRed = Color(0xFFFF3B30);

  /// Warning Orange - iOS systemOrange
  static const Color warningOrange = Color(0xFFFF9500);

  /// Info Blue - Custom teal variant
  static const Color infoBlue = Color(0xFF30B0C0);

  /// Link Blue - iOS systemBlue
  static const Color linkBlue = Color(0xFF007AFF);

  // ============================================================================
  // iOS SYSTEM GRAY SCALE
  // ============================================================================

  /// System Gray - #8E8E93
  static const Color systemGray = Color(0xFF8E8E93);

  /// System Gray 2 - #C7C7CC (light mode)
  static const Color systemGray2 = Color(0xFFC7C7CC);

  /// System Gray 3 - #AEAEB2 (light mode)
  static const Color systemGray3 = Color(0xFFAEAEB2);

  /// System Gray 4 - #8E8E93 (light mode)
  static const Color systemGray4 = Color(0xFF8E8E93);

  /// System Gray 5 - #3A3A3C (dark mode)
  static const Color systemGray5 = Color(0xFF3A3A3C);

  /// System Gray 6 - #F2F2F7 (light mode background)
  static const Color systemGray6 = Color(0xFFF2F2F7);

  // ============================================================================
  // ADDITIONAL UI COLORS
  // ============================================================================

  /// Inactive Gray - For disabled states
  static const Color inactiveGray = Color(0xFF8E8E93);

  /// Divider Light - #E5E5EA (light mode)
  static const Color dividerLight = Color(0xFFE5E5EA);

  /// Divider Dark - #38383A (dark mode)
  static const Color dividerDark = Color(0xFF38383A);

  /// Yellow/Gold - For stars and highlights
  static const Color systemYellow = Color(0xFFFFD700);

  /// Background Light - #F9F9F9 (for pickers)
  static const Color backgroundLight = Color(0xFFF9F9F9);

  // ============================================================================
  // LIGHT THEME COLOR SCHEME
  // ============================================================================

  static CupertinoColorScheme get lightScheme {
    return CupertinoColorScheme(
      scaffoldBackground: lightBackground,
      cardBackground: cardLight,
      primaryText: textPrimaryDark,
      secondaryText: textSecondary,
      tertiaryText: textTertiaryLight,
      primaryAccent: primaryPurple,
      secondaryAccent: secondaryPink,
      tertiaryAccent: tertiaryTeal,
      divider: dividerLight,
      systemBackground: lightBackground,
      secondarySystemBackground: cardLight,
    );
  }

  // ============================================================================
  // DARK THEME COLOR SCHEME
  // ============================================================================

  static CupertinoColorScheme get darkScheme {
    return CupertinoColorScheme(
      scaffoldBackground: darkBackground,
      cardBackground: cardDark,
      primaryText: textPrimaryLight,
      secondaryText: textSecondary,
      tertiaryText: textTertiaryDark,
      primaryAccent: primaryPurple,
      secondaryAccent: secondaryPink,
      tertiaryAccent: tertiaryTeal,
      divider: dividerDark,
      systemBackground: darkBackground,
      secondarySystemBackground: cardDark,
    );
  }

  // ============================================================================
  // HELPER METHODS
  // ============================================================================

  /// Get color scheme based on brightness
  static CupertinoColorScheme getScheme(Brightness brightness) {
    return brightness == Brightness.light ? lightScheme : darkScheme;
  }
}

/// Color scheme data class for light/dark theme colors
class CupertinoColorScheme {
  final Color scaffoldBackground;
  final Color cardBackground;
  final Color primaryText;
  final Color secondaryText;
  final Color tertiaryText;
  final Color primaryAccent;
  final Color secondaryAccent;
  final Color tertiaryAccent;
  final Color divider;
  final Color systemBackground;
  final Color secondarySystemBackground;

  const CupertinoColorScheme({
    required this.scaffoldBackground,
    required this.cardBackground,
    required this.primaryText,
    required this.secondaryText,
    required this.tertiaryText,
    required this.primaryAccent,
    required this.secondaryAccent,
    required this.tertiaryAccent,
    required this.divider,
    required this.systemBackground,
    required this.secondarySystemBackground,
  });
}

