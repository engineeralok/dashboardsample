import 'dart:io';
import 'package:flutter/services.dart';

/// Haptic feedback types for iOS
enum HapticFeedbackType {
  light,
  medium,
  heavy,
  success,
  warning,
  error,
  selection,
}

/// Utility class for haptic feedback with platform checks
/// Provides iOS-style haptic feedback for user interactions
class HapticFeedbackUtils {
  // Private constructor to prevent instantiation
  HapticFeedbackUtils._();

  // ============================================================================
  // PLATFORM CHECK
  // ============================================================================

  /// Check if platform supports haptic feedback (iOS)
  static bool get isSupported => Platform.isIOS;

  // ============================================================================
  // BASIC HAPTIC FEEDBACK
  // ============================================================================

  /// Light impact haptic feedback - 20ms
  /// Use for subtle interactions like button taps
  static Future<void> lightImpact() async {
    if (!isSupported) return;
    await HapticFeedback.lightImpact();
  }

  /// Medium impact haptic feedback - 30ms
  /// Use for standard interactions
  static Future<void> mediumImpact() async {
    if (!isSupported) return;
    await HapticFeedback.mediumImpact();
  }

  /// Heavy impact haptic feedback - 40ms
  /// Use for important interactions or confirmations
  static Future<void> heavyImpact() async {
    if (!isSupported) return;
    await HapticFeedback.heavyImpact();
  }

  /// Selection haptic feedback
  /// Use for selection changes (picker, segmented control)
  static Future<void> selectionClick() async {
    if (!isSupported) return;
    await HapticFeedback.selectionClick();
  }

  // ============================================================================
  // NOTIFICATION HAPTICS
  // ============================================================================

  /// Success notification - triple tap pattern
  /// Use for successful actions (lesson completion, correct answer)
  static Future<void> successNotification() async {
    if (!isSupported) return;
    // Triple light impact for success
    await HapticFeedback.lightImpact();
    await Future.delayed(const Duration(milliseconds: 50));
    await HapticFeedback.lightImpact();
    await Future.delayed(const Duration(milliseconds: 50));
    await HapticFeedback.lightImpact();
  }

  /// Warning notification - double tap pattern
  /// Use for warnings or important notices
  static Future<void> warningNotification() async {
    if (!isSupported) return;
    // Double medium impact for warning
    await HapticFeedback.mediumImpact();
    await Future.delayed(const Duration(milliseconds: 100));
    await HapticFeedback.mediumImpact();
  }

  /// Error notification - three heavy taps
  /// Use for errors or failed actions
  static Future<void> errorNotification() async {
    if (!isSupported) return;
    // Three heavy impacts for error
    await HapticFeedback.heavyImpact();
    await Future.delayed(const Duration(milliseconds: 100));
    await HapticFeedback.heavyImpact();
    await Future.delayed(const Duration(milliseconds: 100));
    await HapticFeedback.heavyImpact();
  }

  // ============================================================================
  // CONVENIENCE METHODS
  // ============================================================================

  /// Trigger haptic feedback based on type
  static Future<void> trigger(HapticFeedbackType type) async {
    switch (type) {
      case HapticFeedbackType.light:
        await lightImpact();
        break;
      case HapticFeedbackType.medium:
        await mediumImpact();
        break;
      case HapticFeedbackType.heavy:
        await heavyImpact();
        break;
      case HapticFeedbackType.success:
        await successNotification();
        break;
      case HapticFeedbackType.warning:
        await warningNotification();
        break;
      case HapticFeedbackType.error:
        await errorNotification();
        break;
      case HapticFeedbackType.selection:
        await selectionClick();
        break;
    }
  }

  // ============================================================================
  // INTERACTION-SPECIFIC HAPTICS
  // ============================================================================

  /// Button tap haptic - light impact
  static Future<void> buttonTap() => lightImpact();

  /// Navigation haptic - selection click
  static Future<void> navigation() => selectionClick();

  /// Toggle switch haptic - selection click
  static Future<void> toggleSwitch() => selectionClick();

  /// Slider drag haptic - selection click
  static Future<void> sliderDrag() => selectionClick();

  /// Long press haptic - medium impact
  static Future<void> longPress() => mediumImpact();

  /// Swipe gesture haptic - light impact
  static Future<void> swipe() => lightImpact();

  /// Pull to refresh haptic - medium impact
  static Future<void> pullToRefresh() => mediumImpact();

  /// Lesson completion haptic - success notification
  static Future<void> lessonComplete() => successNotification();

  /// Quiz correct answer haptic - success notification
  static Future<void> correctAnswer() => successNotification();

  /// Quiz wrong answer haptic - error notification
  static Future<void> wrongAnswer() => errorNotification();

  /// Achievement unlocked haptic - success notification
  static Future<void> achievementUnlocked() => successNotification();
}
