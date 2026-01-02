import 'package:flutter/cupertino.dart';

/// iOS-specific component dimensions following Human Interface Guidelines
/// Provides standard iOS component sizes, icon sizes, and hit target sizes
class AppDimensions {
  // Private constructor to prevent instantiation
  AppDimensions._();

  // ============================================================================
  // NAVIGATION COMPONENTS
  // ============================================================================

  /// Navigation bar height - 44px (iOS standard)
  static const double navigationBarHeight = 44.0;

  /// Tab bar height - 50px + safe area (iOS standard)
  static const double tabBarHeight = 50.0;

  /// Large navigation title height - 52px
  static const double largeNavTitleHeight = 52.0;

  // ============================================================================
  // ICON SIZES
  // ============================================================================

  /// Small icon size - 16px
  static const double iconSmall = 16.0;

  /// Medium icon size - 24px (standard)
  static const double iconMedium = 24.0;

  /// Large icon size - 30px
  static const double iconLarge = 30.0;

  /// Extra large icon size - 32px
  static const double iconExtraLarge = 32.0;

  /// Huge icon size - 48px
  static const double iconHuge = 48.0;

  // ============================================================================
  // BUTTON DIMENSIONS
  // ============================================================================

  /// Button minimum height - 44px (iOS minimum hit target)
  static const double buttonMinHeight = 44.0;

  /// Button border radius - 8px
  static const double buttonBorderRadius = 8.0;

  /// Button horizontal padding - 14px
  static const double buttonHorizontalPadding = 14.0;

  /// Button vertical padding - 6px
  static const double buttonVerticalPadding = 6.0;

  // ============================================================================
  // TEXT FIELD DIMENSIONS
  // ============================================================================

  /// Text field minimum height - 44px
  static const double textFieldMinHeight = 44.0;

  /// Text field border radius - 8px
  static const double textFieldBorderRadius = 8.0;

  /// Text field horizontal padding - 8px
  static const double textFieldHorizontalPadding = 8.0;

  /// Text field vertical padding - 6px
  static const double textFieldVerticalPadding = 6.0;

  // ============================================================================
  // SWITCH DIMENSIONS
  // ============================================================================

  /// Switch track width - 51px
  static const double switchTrackWidth = 51.0;

  /// Switch track height - 31px
  static const double switchTrackHeight = 31.0;

  // ============================================================================
  // SLIDER DIMENSIONS
  // ============================================================================

  /// Slider track height - 2.4px
  static const double sliderTrackHeight = 2.4;

  /// Slider thumb radius - 14px
  static const double sliderThumbRadius = 14.0;

  // ============================================================================
  // CARD DIMENSIONS
  // ============================================================================

  /// Card border radius - 12px
  static const double cardBorderRadius = 12.0;

  /// Card padding - 16px
  static const double cardPadding = 16.0;

  /// Card margin - 16px
  static const double cardMargin = 16.0;

  // ============================================================================
  // LIST ITEM DIMENSIONS
  // ============================================================================

  /// List item minimum height - 44px (iOS standard)
  static const double listItemMinHeight = 44.0;

  /// List item horizontal padding - 16px
  static const double listItemHorizontalPadding = 16.0;

  /// List item vertical padding - 12px
  static const double listItemVerticalPadding = 12.0;

  // ============================================================================
  // HIT TARGET SIZES (Accessibility)
  // ============================================================================

  /// Minimum hit target size - 44x44px (iOS HIG requirement)
  static const double minHitTarget = 44.0;

  /// Minimum hit target size squared
  static const Size minHitTargetSize = Size(minHitTarget, minHitTarget);

  /// Recommended hit target size - 48x48px
  static const double recommendedHitTarget = 48.0;

  /// Recommended hit target size squared
  static const Size recommendedHitTargetSize = Size(
    recommendedHitTarget,
    recommendedHitTarget,
  );

  // ============================================================================
  // PROGRESS BAR DIMENSIONS
  // ============================================================================

  /// Progress bar height - 4px
  static const double progressBarHeight = 4.0;

  /// Progress bar border radius - 2px
  static const double progressBarBorderRadius = 2.0;

  // ============================================================================
  // BADGE/CHIP DIMENSIONS
  // ============================================================================

  /// Badge chip border radius - 16px
  static const double badgeChipBorderRadius = 16.0;

  /// Badge chip horizontal padding - 12px
  static const double badgeChipHorizontalPadding = 12.0;

  /// Badge chip vertical padding - 6px
  static const double badgeChipVerticalPadding = 6.0;

  // ============================================================================
  // ACTION SHEET DIMENSIONS
  // ============================================================================

  /// Action sheet corner radius (top) - 16px
  static const double actionSheetCornerRadius = 16.0;

  /// Action sheet padding - 16px
  static const double actionSheetPadding = 16.0;

  // ============================================================================
  // ALERT DIALOG DIMENSIONS
  // ============================================================================

  /// Alert dialog corner radius - 16px
  static const double alertDialogCornerRadius = 16.0;

  /// Alert dialog padding - 16px
  static const double alertDialogPadding = 16.0;

  // ============================================================================
  // SEGMENTED CONTROL DIMENSIONS
  // ============================================================================

  /// Segmented control border radius - 7px
  static const double segmentedControlBorderRadius = 7.0;

  /// Segmented control padding - 2px (iOS inset)
  static const double segmentedControlPadding = 2.0;

  // ============================================================================
  // ACTIVITY INDICATOR DIMENSIONS
  // ============================================================================

  /// Activity indicator radius - 10px
  static const double activityIndicatorRadius = 10.0;

  // ============================================================================
  // STAR RATING DIMENSIONS
  // ============================================================================

  /// Star size - 16-20px range
  static const double starSizeSmall = 16.0;
  static const double starSizeMedium = 18.0;
  static const double starSizeLarge = 20.0;

  /// Star spacing - 4px
  static const double starSpacing = 4.0;

  // ============================================================================
  // DIVIDER DIMENSIONS
  // ============================================================================

  /// Divider thickness - 0.5px (iOS standard)
  static const double dividerThickness = 0.5;

  /// Divider spacing - 1px
  static const double dividerSpacing = 1.0;

  // ============================================================================
  // HELPER METHODS
  // ============================================================================

  /// Check if size meets minimum hit target requirement
  static bool meetsHitTarget(Size size) {
    return size.width >= minHitTarget && size.height >= minHitTarget;
  }

  /// Get safe area adjusted tab bar height
  static double tabBarHeightWithSafeArea(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    return tabBarHeight + bottomPadding;
  }

  /// Get safe area adjusted navigation bar height
  static double navigationBarHeightWithSafeArea(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return navigationBarHeight + topPadding;
  }
}
