import 'package:flutter/cupertino.dart';

/// iOS spacing system following Human Interface Guidelines
/// Provides consistent spacing constants and border radius values
class CupertinoAppSpacing {
  // Private constructor to prevent instantiation
  CupertinoAppSpacing._();

  // ============================================================================
  // SPACING CONSTANTS (iOS Guidelines)
  // ============================================================================

  /// Extra Small spacing - 4px
  static const double xs = 4.0;

  /// Small spacing - 8px
  static const double sm = 8.0;

  /// Medium spacing - 16px (standard iOS padding)
  static const double md = 16.0;

  /// Large spacing - 24px
  static const double lg = 24.0;

  /// Extra Large spacing - 32px
  static const double xl = 32.0;

  /// Extra Extra Large spacing - 48px
  static const double xxl = 48.0;

  // ============================================================================
  // BORDER RADIUS CONSTANTS (iOS Style)
  // ============================================================================

  /// Small radius - 8px (buttons, small components)
  static const double radiusSmall = 8.0;

  /// Medium radius - 12px (cards, containers)
  static const double radiusMedium = 12.0;

  /// Large radius - 16px (large cards, dialogs, action sheets)
  static const double radiusLarge = 16.0;

  /// Extra Large radius - 20px (full-screen modals)
  static const double radiusExtraLarge = 20.0;

  /// Round radius - 50% (avatars, circular elements)
  static const double radiusRound = 50.0;

  // ============================================================================
  // BORDER RADIUS HELPERS
  // ============================================================================

  /// Get BorderRadius for small components
  static BorderRadius get borderRadiusSmall => BorderRadius.circular(radiusSmall);

  /// Get BorderRadius for medium components
  static BorderRadius get borderRadiusMedium => BorderRadius.circular(radiusMedium);

  /// Get BorderRadius for large components
  static BorderRadius get borderRadiusLarge => BorderRadius.circular(radiusLarge);

  /// Get BorderRadius for extra large components
  static BorderRadius get borderRadiusExtraLarge => BorderRadius.circular(radiusExtraLarge);

  /// Get BorderRadius for round/circular components
  static BorderRadius get borderRadiusRound => BorderRadius.circular(radiusRound);

  // ============================================================================
  // PADDING HELPERS
  // ============================================================================

  /// Standard horizontal padding (16px)
  static EdgeInsets get paddingHorizontal => const EdgeInsets.symmetric(horizontal: md);

  /// Standard vertical padding (16px)
  static EdgeInsets get paddingVertical => const EdgeInsets.symmetric(vertical: md);

  /// Standard all-around padding (16px)
  static EdgeInsets get paddingAll => const EdgeInsets.all(md);

  /// Small horizontal padding (8px)
  static EdgeInsets get paddingHorizontalSmall => const EdgeInsets.symmetric(horizontal: sm);

  /// Small vertical padding (8px)
  static EdgeInsets get paddingVerticalSmall => const EdgeInsets.symmetric(vertical: sm);

  /// Small all-around padding (8px)
  static EdgeInsets get paddingAllSmall => const EdgeInsets.all(sm);

  /// Large horizontal padding (24px)
  static EdgeInsets get paddingHorizontalLarge => const EdgeInsets.symmetric(horizontal: lg);

  /// Large vertical padding (24px)
  static EdgeInsets get paddingVerticalLarge => const EdgeInsets.symmetric(vertical: lg);

  /// Large all-around padding (24px)
  static EdgeInsets get paddingAllLarge => const EdgeInsets.all(lg);

  /// Extra small padding (4px)
  static EdgeInsets get paddingAllXS => const EdgeInsets.all(xs);

  /// Extra large padding (32px)
  static EdgeInsets get paddingAllXL => const EdgeInsets.all(xl);

  // ============================================================================
  // MARGIN HELPERS
  // ============================================================================

  /// Standard horizontal margin (16px)
  static EdgeInsets get marginHorizontal => const EdgeInsets.symmetric(horizontal: md);

  /// Standard vertical margin (16px)
  static EdgeInsets get marginVertical => const EdgeInsets.symmetric(vertical: md);

  /// Standard all-around margin (16px)
  static EdgeInsets get marginAll => const EdgeInsets.all(md);

  /// Small horizontal margin (8px)
  static EdgeInsets get marginHorizontalSmall => const EdgeInsets.symmetric(horizontal: sm);

  /// Small vertical margin (8px)
  static EdgeInsets get marginVerticalSmall => const EdgeInsets.symmetric(vertical: sm);

  /// Small all-around margin (8px)
  static EdgeInsets get marginAllSmall => const EdgeInsets.all(sm);

  /// Large horizontal margin (24px)
  static EdgeInsets get marginHorizontalLarge => const EdgeInsets.symmetric(horizontal: lg);

  /// Large vertical margin (24px)
  static EdgeInsets get marginVerticalLarge => const EdgeInsets.symmetric(vertical: lg);

  /// Large all-around margin (24px)
  static EdgeInsets get marginAllLarge => const EdgeInsets.all(lg);

  // ============================================================================
  // COMPONENT-SPECIFIC PADDING
  // ============================================================================

  /// Button padding - 14px horizontal, 6px vertical
  static EdgeInsets get buttonPadding => const EdgeInsets.symmetric(
        horizontal: 14.0,
        vertical: 6.0,
      );

  /// Text field padding - 8px horizontal, 6px vertical
  static EdgeInsets get textFieldPadding => const EdgeInsets.symmetric(
        horizontal: 8.0,
        vertical: 6.0,
      );

  /// Card padding - 16px all around
  static EdgeInsets get cardPadding => paddingAll;

  /// List item padding - 16px horizontal, 12px vertical
  static EdgeInsets get listItemPadding => const EdgeInsets.symmetric(
        horizontal: md,
        vertical: 12.0,
      );

  /// Section padding - 16px horizontal, 8px vertical
  static EdgeInsets get sectionPadding => const EdgeInsets.symmetric(
        horizontal: md,
        vertical: sm,
      );

  // ============================================================================
  // SAFE AREA HELPERS
  // ============================================================================

  /// Safe area padding for top (notch/Dynamic Island)
  static EdgeInsets safeAreaTop(BuildContext context) {
    return EdgeInsets.only(top: MediaQuery.of(context).padding.top);
  }

  /// Safe area padding for bottom (home indicator)
  static EdgeInsets safeAreaBottom(BuildContext context) {
    return EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom);
  }

  /// Safe area padding for sides (landscape)
  static EdgeInsets safeAreaSides(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    return EdgeInsets.only(
      left: padding.left,
      right: padding.right,
    );
  }

  /// Safe area padding for all sides
  static EdgeInsets safeAreaAll(BuildContext context) {
    return MediaQuery.of(context).padding;
  }
}

