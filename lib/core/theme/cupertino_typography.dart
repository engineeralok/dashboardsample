import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'cupertino_colors.dart';

/// iOS Cupertino typography system following Human Interface Guidelines
/// Matches SF Pro Display/Text specifications with exact font sizes and weights
class CupertinoAppTypography {
  // Private constructor to prevent instantiation
  CupertinoAppTypography._();

  // ============================================================================
  // FONT FAMILIES
  // ============================================================================

  /// Main font family - SF Pro Display (iOS 13+)
  /// Falls back to system font on older iOS versions
  static const String fontFamily = '.SF Pro Display';

  /// Text font family - SF Pro Text
  static const String textFontFamily = '.SF Pro Text';

  /// Japanese font fallback
  static const String japaneseFontFamily = 'Hiragino Sans';

  // ============================================================================
  // FONT WEIGHTS (iOS Standard)
  // ============================================================================

  static const FontWeight regular = FontWeight.w400; // Normal
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight heavy = FontWeight.w800;

  // ============================================================================
  // TEXT STYLES - LIGHT THEME
  // ============================================================================

  /// Extra Large Title - 34px, weight 700, line height 41px
  static TextStyle extraLargeTitleLight([Color? color]) {
    return TextStyle(
      fontSize: 34,
      fontWeight: bold,
      height: 41 / 34, // Line height / font size
      letterSpacing: 0.37,
      color: color ?? CupertinoAppColors.textPrimaryDark,
      fontFamily: fontFamily,
    );
  }

  /// Large Title - 28px, weight 700, line height 34px
  static TextStyle largeTitleLight([Color? color]) {
    return TextStyle(
      fontSize: 28,
      fontWeight: bold,
      height: 34 / 28,
      letterSpacing: 0.36,
      color: color ?? CupertinoAppColors.textPrimaryDark,
      fontFamily: fontFamily,
    );
  }

  /// Title 1 - 24px, weight 700, line height 29px
  static TextStyle title1Light([Color? color]) {
    return TextStyle(
      fontSize: 24,
      fontWeight: bold,
      height: 29 / 24,
      letterSpacing: 0.38,
      color: color ?? CupertinoAppColors.textPrimaryDark,
      fontFamily: fontFamily,
    );
  }

  /// Title 2 - 20px, weight 700, line height 24px
  static TextStyle title2Light([Color? color]) {
    return TextStyle(
      fontSize: 20,
      fontWeight: bold,
      height: 24 / 20,
      letterSpacing: 0.38,
      color: color ?? CupertinoAppColors.textPrimaryDark,
      fontFamily: fontFamily,
    );
  }

  /// Title 3 - 18px, weight 600, line height 22px
  static TextStyle title3Light([Color? color]) {
    return TextStyle(
      fontSize: 18,
      fontWeight: semibold,
      height: 22 / 18,
      letterSpacing: -0.41,
      color: color ?? CupertinoAppColors.textPrimaryDark,
      fontFamily: fontFamily,
    );
  }

  /// Headline - 17px, weight 600, line height 21px
  static TextStyle headlineLight([Color? color]) {
    return TextStyle(
      fontSize: 17,
      fontWeight: semibold,
      height: 21 / 17,
      letterSpacing: -0.41,
      color: color ?? CupertinoAppColors.textPrimaryDark,
      fontFamily: textFontFamily,
    );
  }

  /// Body - 17px, weight 400, line height 21px
  static TextStyle bodyLight([Color? color]) {
    return TextStyle(
      fontSize: 17,
      fontWeight: regular,
      height: 21 / 17,
      letterSpacing: -0.41,
      color: color ?? CupertinoAppColors.textPrimaryDark,
      fontFamily: textFontFamily,
    );
  }

  /// Callout - 16px, weight 400, line height 21px
  static TextStyle calloutLight([Color? color]) {
    return TextStyle(
      fontSize: 16,
      fontWeight: regular,
      height: 21 / 16,
      letterSpacing: -0.32,
      color: color ?? CupertinoAppColors.textPrimaryDark,
      fontFamily: textFontFamily,
    );
  }

  /// Subheadline - 15px, weight 400, line height 20px
  static TextStyle subheadlineLight([Color? color]) {
    return TextStyle(
      fontSize: 15,
      fontWeight: regular,
      height: 20 / 15,
      letterSpacing: -0.24,
      color: color ?? CupertinoAppColors.textSecondary,
      fontFamily: textFontFamily,
    );
  }

  /// Caption 1 - 13px, weight 400, line height 18px
  static TextStyle caption1Light([Color? color]) {
    return TextStyle(
      fontSize: 13,
      fontWeight: regular,
      height: 18 / 13,
      letterSpacing: -0.08,
      color: color ?? CupertinoAppColors.textSecondary,
      fontFamily: textFontFamily,
    );
  }

  /// Caption 2 - 12px, weight 400, line height 16px
  static TextStyle caption2Light([Color? color]) {
    return TextStyle(
      fontSize: 12,
      fontWeight: regular,
      height: 16 / 12,
      letterSpacing: 0,
      color: color ?? CupertinoAppColors.textSecondary,
      fontFamily: textFontFamily,
    );
  }

  // ============================================================================
  // TEXT STYLES - DARK THEME
  // ============================================================================

  /// Extra Large Title - 34px, weight 700, line height 41px
  static TextStyle extraLargeTitleDark([Color? color]) {
    return TextStyle(
      fontSize: 34,
      fontWeight: bold,
      height: 41 / 34,
      letterSpacing: 0.37,
      color: color ?? CupertinoAppColors.textPrimaryLight,
      fontFamily: fontFamily,
    );
  }

  /// Large Title - 28px, weight 700, line height 34px
  static TextStyle largeTitleDark([Color? color]) {
    return TextStyle(
      fontSize: 28,
      fontWeight: bold,
      height: 34 / 28,
      letterSpacing: 0.36,
      color: color ?? CupertinoAppColors.textPrimaryLight,
      fontFamily: fontFamily,
    );
  }

  /// Title 1 - 24px, weight 700, line height 29px
  static TextStyle title1Dark([Color? color]) {
    return TextStyle(
      fontSize: 24,
      fontWeight: bold,
      height: 29 / 24,
      letterSpacing: 0.38,
      color: color ?? CupertinoAppColors.textPrimaryLight,
      fontFamily: fontFamily,
    );
  }

  /// Title 2 - 20px, weight 700, line height 24px
  static TextStyle title2Dark([Color? color]) {
    return TextStyle(
      fontSize: 20,
      fontWeight: bold,
      height: 24 / 20,
      letterSpacing: 0.38,
      color: color ?? CupertinoAppColors.textPrimaryLight,
      fontFamily: fontFamily,
    );
  }

  /// Title 3 - 18px, weight 600, line height 22px
  static TextStyle title3Dark([Color? color]) {
    return TextStyle(
      fontSize: 18,
      fontWeight: semibold,
      height: 22 / 18,
      letterSpacing: -0.41,
      color: color ?? CupertinoAppColors.textPrimaryLight,
      fontFamily: fontFamily,
    );
  }

  /// Headline - 17px, weight 600, line height 21px
  static TextStyle headlineDark([Color? color]) {
    return TextStyle(
      fontSize: 17,
      fontWeight: semibold,
      height: 21 / 17,
      letterSpacing: -0.41,
      color: color ?? CupertinoAppColors.textPrimaryLight,
      fontFamily: textFontFamily,
    );
  }

  /// Body - 17px, weight 400, line height 21px
  static TextStyle bodyDark([Color? color]) {
    return TextStyle(
      fontSize: 17,
      fontWeight: regular,
      height: 21 / 17,
      letterSpacing: -0.41,
      color: color ?? CupertinoAppColors.textPrimaryLight,
      fontFamily: textFontFamily,
    );
  }

  /// Callout - 16px, weight 400, line height 21px
  static TextStyle calloutDark([Color? color]) {
    return TextStyle(
      fontSize: 16,
      fontWeight: regular,
      height: 21 / 16,
      letterSpacing: -0.32,
      color: color ?? CupertinoAppColors.textPrimaryLight,
      fontFamily: textFontFamily,
    );
  }

  /// Subheadline - 15px, weight 400, line height 20px
  static TextStyle subheadlineDark([Color? color]) {
    return TextStyle(
      fontSize: 15,
      fontWeight: regular,
      height: 20 / 15,
      letterSpacing: -0.24,
      color: color ?? CupertinoAppColors.textSecondary,
      fontFamily: textFontFamily,
    );
  }

  /// Caption 1 - 13px, weight 400, line height 18px
  static TextStyle caption1Dark([Color? color]) {
    return TextStyle(
      fontSize: 13,
      fontWeight: regular,
      height: 18 / 13,
      letterSpacing: -0.08,
      color: color ?? CupertinoAppColors.textSecondary,
      fontFamily: textFontFamily,
    );
  }

  /// Caption 2 - 12px, weight 400, line height 16px
  static TextStyle caption2Dark([Color? color]) {
    return TextStyle(
      fontSize: 12,
      fontWeight: regular,
      height: 16 / 12,
      letterSpacing: 0,
      color: color ?? CupertinoAppColors.textSecondary,
      fontFamily: textFontFamily,
    );
  }

  // ============================================================================
  // DYNAMIC TYPE SUPPORT
  // ============================================================================

  /// Get text style with Dynamic Type scaling support
  /// Respects MediaQuery.textScaleFactor for accessibility
  static TextStyle withScaling(
    TextStyle baseStyle,
    BuildContext context, {
    double minScale = 0.8,
    double maxScale = 1.5,
  }) {
    final textScaleFactor = MediaQuery.textScaleFactorOf(context);
    final clampedScale = textScaleFactor.clamp(minScale, maxScale);
    
    return baseStyle.copyWith(
      fontSize: (baseStyle.fontSize ?? 17) * clampedScale,
      height: baseStyle.height != null
          ? (baseStyle.height! * clampedScale)
          : null,
    );
  }

  // ============================================================================
  // HELPER METHODS
  // ============================================================================

  /// Get text style based on brightness
  static TextStyle getStyle(
    TextStyle Function([Color?]) styleGetter,
    Brightness brightness, [
    Color? color,
  ]) {
    return styleGetter(color);
  }

  /// Create CupertinoTextThemeData for light theme
  static CupertinoTextThemeData lightTextTheme() {
    return CupertinoTextThemeData(
      textStyle: bodyLight(),
      actionTextStyle: headlineLight(),
      tabLabelTextStyle: caption1Light(),
      navTitleTextStyle: title2Light(),
      navLargeTitleTextStyle: largeTitleLight(),
      navActionTextStyle: headlineLight(),
      pickerTextStyle: bodyLight(),
      dateTimePickerTextStyle: bodyLight(),
    );
  }

  /// Create CupertinoTextThemeData for dark theme
  static CupertinoTextThemeData darkTextTheme() {
    return CupertinoTextThemeData(
      textStyle: bodyDark(),
      actionTextStyle: headlineDark(),
      tabLabelTextStyle: caption1Dark(),
      navTitleTextStyle: title2Dark(),
      navLargeTitleTextStyle: largeTitleDark(),
      navActionTextStyle: headlineDark(),
      pickerTextStyle: bodyDark(),
      dateTimePickerTextStyle: bodyDark(),
    );
  }
}

