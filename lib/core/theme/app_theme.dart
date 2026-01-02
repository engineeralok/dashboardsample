import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'cupertino_colors.dart';
import 'cupertino_typography.dart';
import 'cupertino_spacing.dart';
import 'cupertino_shadows.dart';
import '../constants/app_dimensions.dart';

/// Main iOS Cupertino theme configuration class
/// Provides complete light and dark theme support following iOS Human Interface Guidelines
class AppTheme {
  // Private constructor to prevent instantiation
  AppTheme._();

  // ============================================================================
  // ANIMATION CONFIGURATION
  // ============================================================================

  /// Quick animation duration - 200ms
  static const Duration quickAnimation = Duration(milliseconds: 200);

  /// Normal animation duration - 300ms
  static const Duration normalAnimation = Duration(milliseconds: 300);

  /// Slow animation duration - 500ms
  static const Duration slowAnimation = Duration(milliseconds: 500);

  /// Spring animation configuration
  static const SpringDescription springAnimation = SpringDescription(
    mass: 1.0,
    stiffness: 100.0,
    damping: 0.7,
  );

  /// Animation curve - Cubic easeInOut (mimics iOS spring curves)
  static const Curve animationCurve = Curves.easeInOutCubic;

  // ============================================================================
  // OPACITY & STATE VALUES
  // ============================================================================

  /// Disabled opacity - 0.5 (iOS convention)
  static const double opacityDisabled = 0.5;

  /// Hover opacity - 0.92 (subtle press feedback)
  static const double opacityHover = 0.92;

  /// Pressed opacity - 0.85 (more pronounced press feedback)
  static const double opacityPressed = 0.85;

  /// Focus opacity - 0.95 (subtle focus ring or highlight)
  static const double opacityFocus = 0.95;

  // ============================================================================
  // LIGHT THEME
  // ============================================================================

  static CupertinoThemeData get lightTheme {
    final colorScheme = CupertinoAppColors.lightScheme;

    return CupertinoThemeData(
      brightness: Brightness.light,
      primaryColor: CupertinoAppColors.primaryPurple,
      scaffoldBackgroundColor: colorScheme.scaffoldBackground,
      barBackgroundColor: CupertinoAppColors.cardLight,
      textTheme: CupertinoTextThemeData(
        textStyle: CupertinoAppTypography.bodyLight(colorScheme.primaryText),
        actionTextStyle: CupertinoAppTypography.headlineLight(
          colorScheme.primaryText,
        ),
        tabLabelTextStyle: CupertinoAppTypography.caption1Light(
          colorScheme.secondaryText,
        ),
        navTitleTextStyle: CupertinoAppTypography.title2Light(
          colorScheme.primaryText,
        ),
        navLargeTitleTextStyle: CupertinoAppTypography.largeTitleLight(
          colorScheme.primaryText,
        ),
        navActionTextStyle: CupertinoAppTypography.headlineLight(
          CupertinoAppColors.linkBlue,
        ),
        pickerTextStyle: CupertinoAppTypography.bodyLight(
          colorScheme.primaryText,
        ),
        dateTimePickerTextStyle: CupertinoAppTypography.bodyLight(
          colorScheme.primaryText,
        ),
      ),
      primaryContrastingColor: CupertinoColors.white,
    );
  }

  // ============================================================================
  // DARK THEME
  // ============================================================================

  static CupertinoThemeData get darkTheme {
    final colorScheme = CupertinoAppColors.darkScheme;

    return CupertinoThemeData(
      brightness: Brightness.dark,
      primaryColor: CupertinoAppColors.primaryPurple,
      scaffoldBackgroundColor: colorScheme.scaffoldBackground,
      barBackgroundColor: CupertinoAppColors.cardDark,
      textTheme: CupertinoTextThemeData(
        textStyle: CupertinoAppTypography.bodyDark(colorScheme.primaryText),
        actionTextStyle: CupertinoAppTypography.headlineDark(
          colorScheme.primaryText,
        ),
        tabLabelTextStyle: CupertinoAppTypography.caption1Dark(
          colorScheme.secondaryText,
        ),
        navTitleTextStyle: CupertinoAppTypography.title2Dark(
          colorScheme.primaryText,
        ),
        navLargeTitleTextStyle: CupertinoAppTypography.largeTitleDark(
          colorScheme.primaryText,
        ),
        navActionTextStyle: CupertinoAppTypography.headlineDark(
          CupertinoAppColors.linkBlue,
        ),
        pickerTextStyle: CupertinoAppTypography.bodyDark(
          colorScheme.primaryText,
        ),
        dateTimePickerTextStyle: CupertinoAppTypography.bodyDark(
          colorScheme.primaryText,
        ),
      ),
      primaryContrastingColor: CupertinoColors.white,
    );
  }

  // ============================================================================
  // COMPONENT STYLES - CUPERTINO BUTTON
  // ============================================================================

  /// Get color for primary CupertinoButton
  static Color get primaryButtonColor => CupertinoAppColors.primaryPurple;

  /// Get color for secondary CupertinoButton
  static Color get secondaryButtonColor => CupertinoAppColors.tertiaryTeal;

  /// Get disabled color for CupertinoButton
  static Color get buttonDisabledColor =>
      CupertinoAppColors.inactiveGray.withOpacity(opacityDisabled);

  /// Get pressed color for primary button
  static Color get primaryButtonPressedColor =>
      CupertinoAppColors.primaryPurple.withOpacity(opacityPressed);

  /// Get pressed color for secondary button
  static Color get secondaryButtonPressedColor =>
      CupertinoAppColors.tertiaryTeal.withOpacity(opacityPressed);

  // ============================================================================
  // COMPONENT STYLES - NAVIGATION BAR
  // ============================================================================

  /// Get background color for CupertinoNavigationBar (light theme)
  static Color get lightNavigationBarBackground => CupertinoAppColors.cardLight;

  /// Get background color for CupertinoNavigationBar (dark theme)
  static Color get darkNavigationBarBackground => CupertinoAppColors.cardDark;

  /// Get border for CupertinoNavigationBar (light theme)
  static Border get lightNavigationBarBorder => Border(
    bottom: BorderSide(
      color: CupertinoAppColors.dividerLight,
      width: AppDimensions.dividerThickness,
    ),
  );

  /// Get border for CupertinoNavigationBar (dark theme)
  static Border get darkNavigationBarBorder => Border(
    bottom: BorderSide(
      color: CupertinoAppColors.dividerDark,
      width: AppDimensions.dividerThickness,
    ),
  );

  // ============================================================================
  // COMPONENT STYLES - TAB BAR
  // ============================================================================

  /// Get background color for CupertinoTabBar (light theme)
  static Color get lightTabBarBackground => CupertinoAppColors.cardLight;

  /// Get background color for CupertinoTabBar (dark theme)
  static Color get darkTabBarBackground => CupertinoAppColors.cardDark;

  /// Get border for CupertinoTabBar (light theme)
  static Border get lightTabBarBorder => Border(
    top: BorderSide(
      color: CupertinoAppColors.dividerLight,
      width: AppDimensions.dividerThickness,
    ),
  );

  /// Get border for CupertinoTabBar (dark theme)
  static Border get darkTabBarBorder => Border(
    top: BorderSide(
      color: CupertinoAppColors.dividerDark,
      width: AppDimensions.dividerThickness,
    ),
  );

  /// Get active color for CupertinoTabBar
  static Color get tabBarActiveColor => CupertinoAppColors.linkBlue;

  /// Get inactive color for CupertinoTabBar
  static Color get tabBarInactiveColor => CupertinoAppColors.inactiveGray;

  // ============================================================================
  // COMPONENT STYLES - TEXT FIELD
  // ============================================================================

  /// Get CupertinoTextField decoration for light theme
  static BoxDecoration get lightTextFieldDecoration {
    return BoxDecoration(
      color: CupertinoAppColors.cardLight,
      border: Border.all(
        color: CupertinoAppColors.dividerLight,
        width: AppDimensions.dividerThickness,
      ),
      borderRadius: CupertinoAppSpacing.borderRadiusSmall,
    );
  }

  /// Get CupertinoTextField decoration for dark theme
  static BoxDecoration get darkTextFieldDecoration {
    return BoxDecoration(
      color: CupertinoAppColors.systemGray5,
      border: Border.all(
        color: CupertinoAppColors.dividerDark,
        width: AppDimensions.dividerThickness,
      ),
      borderRadius: CupertinoAppSpacing.borderRadiusSmall,
    );
  }

  // ============================================================================
  // COMPONENT STYLES - SWITCH
  // ============================================================================

  /// Get active color for CupertinoSwitch
  static Color get switchActiveColor => CupertinoAppColors.successGreen;

  /// Get inactive color for CupertinoSwitch
  static Color get switchInactiveColor => CupertinoAppColors.systemGray2;

  // ============================================================================
  // COMPONENT STYLES - SLIDER
  // ============================================================================

  /// Get active color for CupertinoSlider
  static Color get sliderActiveColor => CupertinoAppColors.linkBlue;

  /// Get inactive color for CupertinoSlider (light theme)
  static Color get sliderInactiveColorLight => CupertinoAppColors.systemGray2;

  /// Get inactive color for CupertinoSlider (dark theme)
  static Color get sliderInactiveColorDark => CupertinoAppColors.systemGray5;

  // ============================================================================
  // COMPONENT STYLES - SEGMENTED CONTROL
  // ============================================================================

  /// Get CupertinoSegmentedControl style
  static Map<int, Color> get segmentedControlSelectedColor => {
    0: CupertinoAppColors.linkBlue,
  };

  /// Get CupertinoSegmentedControl unselected color
  static Color get segmentedControlUnselectedColor =>
      CupertinoAppColors.linkBlue;

  // ============================================================================
  // COMPONENT STYLES - ACTIVITY INDICATOR
  // ============================================================================

  /// Get color for CupertinoActivityIndicator
  static Color get activityIndicatorColor => CupertinoAppColors.inactiveGray;

  /// Get radius for CupertinoActivityIndicator
  static double get activityIndicatorRadius =>
      AppDimensions.activityIndicatorRadius;

  // ============================================================================
  // COMPONENT STYLES - ACTION SHEET
  // ============================================================================

  /// Get background color for CupertinoActionSheet (light theme)
  static Color get lightActionSheetBackground => CupertinoAppColors.cardLight;

  /// Get background color for CupertinoActionSheet (dark theme)
  static Color get darkActionSheetBackground => CupertinoAppColors.cardDark;

  /// Get title text color for CupertinoActionSheet
  static Color get actionSheetTitleColor => CupertinoAppColors.textSecondary;

  /// Get action text color for CupertinoActionSheet (primary)
  static Color get actionSheetActionColor => CupertinoAppColors.linkBlue;

  /// Get destructive action text color for CupertinoActionSheet
  static Color get actionSheetDestructiveColor =>
      CupertinoAppColors.secondaryPink;

  // ============================================================================
  // COMPONENT STYLES - ALERT DIALOG
  // ============================================================================

  /// Get background color for CupertinoAlertDialog (light theme)
  static Color get lightAlertDialogBackground =>
      CupertinoAppColors.lightBackground;

  /// Get background color for CupertinoAlertDialog (dark theme)
  static Color get darkAlertDialogBackground =>
      CupertinoAppColors.darkBackground;

  /// Get title text style for CupertinoAlertDialog
  static TextStyle get alertDialogTitleStyle =>
      CupertinoAppTypography.headlineLight();

  /// Get content text style for CupertinoAlertDialog
  static TextStyle get alertDialogContentStyle =>
      CupertinoAppTypography.caption1Light();

  /// Get button text color for CupertinoAlertDialog (default)
  static Color get alertDialogButtonColor => CupertinoAppColors.linkBlue;

  /// Get button text color for CupertinoAlertDialog (destructive)
  static Color get alertDialogDestructiveColor =>
      CupertinoAppColors.secondaryPink;

  // ============================================================================
  // COMPONENT STYLES - DATE PICKER
  // ============================================================================

  /// Get background color for CupertinoDatePicker (light theme)
  static Color get lightDatePickerBackground =>
      CupertinoAppColors.backgroundLight;

  /// Get background color for CupertinoDatePicker (dark theme)
  static Color get darkDatePickerBackground =>
      CupertinoAppColors.darkBackground;

  /// Get divider color for CupertinoDatePicker (light theme)
  static Color get lightDatePickerDivider => CupertinoAppColors.dividerLight;

  /// Get divider color for CupertinoDatePicker (dark theme)
  static Color get darkDatePickerDivider => CupertinoAppColors.dividerDark;

  // ============================================================================
  // CUSTOM COMPONENT STYLES - LESSON CARD
  // ============================================================================

  /// Get background color for LessonCard (light theme)
  static Color get lightLessonCardBackground => CupertinoAppColors.cardLight;

  /// Get background color for LessonCard (dark theme)
  static Color get darkLessonCardBackground => CupertinoAppColors.cardDark;

  /// Get border radius for LessonCard
  static BorderRadius get lessonCardBorderRadius =>
      CupertinoAppSpacing.borderRadiusMedium;

  /// Get padding for LessonCard
  static EdgeInsets get lessonCardPadding => CupertinoAppSpacing.cardPadding;

  /// Get shadow for LessonCard
  static List<BoxShadow> get lessonCardShadow => CupertinoAppShadows.cardShadow;

  /// Get divider color for LessonCard (light theme)
  static Color get lightLessonCardDivider => CupertinoAppColors.dividerLight;

  /// Get divider color for LessonCard (dark theme)
  static Color get darkLessonCardDivider => CupertinoAppColors.dividerDark;

  // ============================================================================
  // CUSTOM COMPONENT STYLES - PROGRESS BAR
  // ============================================================================

  /// Get background color for ProgressBar (light theme)
  static Color get lightProgressBarBackground =>
      CupertinoAppColors.dividerLight;

  /// Get background color for ProgressBar (dark theme)
  static Color get darkProgressBarBackground => CupertinoAppColors.systemGray5;

  /// Get progress color for ProgressBar (teal variant)
  static Color get progressBarTealColor => CupertinoAppColors.tertiaryTeal;

  /// Get progress color for ProgressBar (purple variant)
  static Color get progressBarPurpleColor => CupertinoAppColors.primaryPurple;

  /// Get height for ProgressBar
  static double get progressBarHeight => AppDimensions.progressBarHeight;

  /// Get border radius for ProgressBar
  static double get progressBarBorderRadius =>
      AppDimensions.progressBarBorderRadius;

  // ============================================================================
  // CUSTOM COMPONENT STYLES - BADGE CHIP
  // ============================================================================

  /// Get background color for BadgeChip (light theme)
  static Color get lightBadgeChipBackground => CupertinoAppColors.dividerLight;

  /// Get background color for BadgeChip (dark theme)
  static Color get darkBadgeChipBackground => CupertinoAppColors.systemGray5;

  /// Get text color for BadgeChip (light theme)
  static Color get lightBadgeChipText => CupertinoAppColors.textPrimaryDark;

  /// Get text color for BadgeChip (dark theme)
  static Color get darkBadgeChipText => CupertinoAppColors.textPrimaryLight;

  /// Get padding for BadgeChip
  static EdgeInsets get badgeChipPadding => EdgeInsets.symmetric(
    horizontal: AppDimensions.badgeChipHorizontalPadding,
    vertical: AppDimensions.badgeChipVerticalPadding,
  );

  /// Get border radius for BadgeChip
  static BorderRadius get badgeChipBorderRadius =>
      BorderRadius.circular(AppDimensions.badgeChipBorderRadius);

  // ============================================================================
  // CUSTOM COMPONENT STYLES - DIFFICULTY STARS
  // ============================================================================

  /// Get filled star color
  static Color get filledStarColor => CupertinoAppColors.systemYellow;

  /// Get empty star color
  static Color get emptyStarColor => CupertinoAppColors.systemGray2;

  /// Get star size (small)
  static double get starSizeSmall => AppDimensions.starSizeSmall;

  /// Get star size (medium)
  static double get starSizeMedium => AppDimensions.starSizeMedium;

  /// Get star size (large)
  static double get starSizeLarge => AppDimensions.starSizeLarge;

  /// Get star spacing
  static double get starSpacing => AppDimensions.starSpacing;

  // ============================================================================
  // CUSTOM COMPONENT STYLES - COMPLETION INDICATOR
  // ============================================================================

  /// Get completed indicator color
  static Color get completedIndicatorColor => CupertinoAppColors.successGreen;

  /// Get in progress indicator color
  static Color get inProgressIndicatorColor => CupertinoAppColors.systemYellow;

  /// Get not started indicator color
  static Color get notStartedIndicatorColor => CupertinoAppColors.systemGray2;

  // ============================================================================
  // STATUS BAR CONFIGURATION
  // ============================================================================

  /// Get SystemUiOverlayStyle for light theme
  static SystemUiOverlayStyle get lightStatusBarStyle {
    return const SystemUiOverlayStyle(
      statusBarColor: CupertinoColors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    );
  }

  /// Get SystemUiOverlayStyle for dark theme
  static SystemUiOverlayStyle get darkStatusBarStyle {
    return const SystemUiOverlayStyle(
      statusBarColor: CupertinoColors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    );
  }

  // ============================================================================
  // HELPER METHODS
  // ============================================================================

  /// Get theme based on brightness
  static CupertinoThemeData getTheme(Brightness brightness) {
    return brightness == Brightness.light ? lightTheme : darkTheme;
  }

  /// Get color scheme based on brightness
  static CupertinoColorScheme getColorScheme(Brightness brightness) {
    return CupertinoAppColors.getScheme(brightness);
  }

  /// Get navigation bar background color based on brightness
  static Color getNavigationBarBackground(Brightness brightness) {
    return brightness == Brightness.light
        ? lightNavigationBarBackground
        : darkNavigationBarBackground;
  }

  /// Get navigation bar border based on brightness
  static Border getNavigationBarBorder(Brightness brightness) {
    return brightness == Brightness.light
        ? lightNavigationBarBorder
        : darkNavigationBarBorder;
  }

  /// Get tab bar background color based on brightness
  static Color getTabBarBackground(Brightness brightness) {
    return brightness == Brightness.light
        ? lightTabBarBackground
        : darkTabBarBackground;
  }

  /// Get tab bar border based on brightness
  static Border getTabBarBorder(Brightness brightness) {
    return brightness == Brightness.light
        ? lightTabBarBorder
        : darkTabBarBorder;
  }

  /// Get text field decoration based on brightness
  static BoxDecoration getTextFieldDecoration(Brightness brightness) {
    return brightness == Brightness.light
        ? lightTextFieldDecoration
        : darkTextFieldDecoration;
  }

  /// Get status bar style based on brightness
  static SystemUiOverlayStyle getStatusBarStyle(Brightness brightness) {
    return brightness == Brightness.light
        ? lightStatusBarStyle
        : darkStatusBarStyle;
  }
}
