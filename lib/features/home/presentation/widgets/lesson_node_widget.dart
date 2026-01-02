import 'package:flutter/cupertino.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/utils/haptic_feedback_utils.dart';
import '../../../lessons/data/models/lesson_model.dart';
import '../../../progress/data/models/progress_model.dart';

class LessonNodeWidget extends StatelessWidget {
  final LessonModel lesson;
  final ProgressModel progress;
  final bool isUnlocked;
  final bool isCompleted;
  final bool isCurrent;
  final VoidCallback? onTap;

  const LessonNodeWidget({
    super.key,
    required this.lesson,
    required this.progress,
    required this.isUnlocked,
    this.isCompleted = false,
    this.isCurrent = false,
    this.onTap,
  });

  String _getCategoryEmoji(String category) {
    switch (category) {
      case 'hiragana':
        return '🈁';
      case 'katakana':
        return '🈂';
      case 'kanji':
        return '🉐';
      case 'numbers':
        return '🔢';
      case 'grammar':
        return '📖';
      case 'vocabulary':
        return '📚';
      default:
        return '📝';
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = 60.0;

    if (!isUnlocked) {
      return _buildLockedNode(context, size);
    }

    if (isCompleted) {
      return _buildCompletedNode(size);
    }

    if (isCurrent) {
      return _buildCurrentNode(size);
    }

    return _buildUnlockedNode(size);
  }

  Widget _buildLockedNode(BuildContext context, double size) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);

    return GestureDetector(
      onTap: null,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colorScheme.cardBackground,
          border: Border.all(color: colorScheme.divider, width: 2),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              CupertinoIcons.lock,
              color: CupertinoAppColors.textSecondary,
              size: size * 0.4,
            ),
            Positioned(
              bottom: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: colorScheme.divider,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  _getCategoryEmoji(lesson.category),
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletedNode(double size) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          HapticFeedbackUtils.lightImpact();
          onTap!();
        }
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: CupertinoAppColors.successGreen,
          border: Border.all(color: CupertinoAppColors.successGreen, width: 3),
          boxShadow: [
            BoxShadow(
              color: CupertinoAppColors.successGreen.withOpacity(0.3),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(
              CupertinoIcons.check_mark,
              color: CupertinoColors.white,
              size: 30,
            ),
            Positioned(
              bottom: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  _getCategoryEmoji(lesson.category),
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentNode(double size) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          HapticFeedbackUtils.buttonTap();
          onTap!();
        }
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [
              CupertinoAppColors.primaryPurple,
              CupertinoAppColors.secondaryPink,
            ],
          ),
          border: Border.all(color: CupertinoColors.white, width: 3),
          boxShadow: [
            BoxShadow(
              color: CupertinoAppColors.primaryPurple.withOpacity(0.5),
              blurRadius: 12,
              spreadRadius: 3,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              _getCategoryEmoji(lesson.category),
              style: TextStyle(fontSize: size * 0.4),
            ),
            Positioned(
              top: 2,
              right: 2,
              child: Container(
                width: 16,
                height: 16,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: CupertinoColors.white,
                ),
                child: const Icon(
                  CupertinoIcons.play_fill,
                  size: 12,
                  color: CupertinoAppColors.primaryPurple,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnlockedNode(double size) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          HapticFeedbackUtils.selectionClick();
          onTap!();
        }
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: CupertinoAppColors.primaryPurple.withOpacity(0.1),
          border: Border.all(color: CupertinoAppColors.primaryPurple, width: 2),
        ),
        child: Center(
          child: Text(
            _getCategoryEmoji(lesson.category),
            style: TextStyle(fontSize: size * 0.4),
          ),
        ),
      ),
    );
  }
}
