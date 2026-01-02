import 'package:flutter/cupertino.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../../../core/utils/haptic_feedback_utils.dart';
import '../../data/models/lesson_model.dart';

class LessonCard extends StatelessWidget {
  final LessonModel lesson;
  final VoidCallback? onTap;
  final bool isUnlocked;
  final bool isCompleted;

  const LessonCard({
    super.key,
    required this.lesson,
    this.onTap,
    this.isUnlocked = true,
    this.isCompleted = false,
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
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);

    return Opacity(
      opacity: isUnlocked ? 1.0 : 0.6,
      child: GestureDetector(
        onTap: isUnlocked && onTap != null
            ? () {
                HapticFeedbackUtils.lightImpact();
                onTap!();
              }
            : null,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: CupertinoAppSpacing.paddingAll,
          decoration: BoxDecoration(
            color: isCompleted
                ? CupertinoAppColors.successGreen.withOpacity(0.1)
                : isUnlocked
                    ? colorScheme.cardBackground
                    : colorScheme.secondarySystemBackground,
            borderRadius: CupertinoAppSpacing.borderRadiusMedium,
          ),
          child: Row(
            children: [
              // Category Icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? CupertinoAppColors.successGreen.withOpacity(0.2)
                      : isUnlocked
                          ? CupertinoAppColors.primaryPurple.withOpacity(0.1)
                          : colorScheme.divider,
                  borderRadius: CupertinoAppSpacing.borderRadiusMedium,
                  border: isCompleted
                      ? Border.all(
                          color: CupertinoAppColors.successGreen,
                          width: 2,
                        )
                      : null,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      _getCategoryEmoji(lesson.category),
                      style: const TextStyle(fontSize: 32),
                    ),
                    if (!isUnlocked)
                      Positioned(
                        top: 2,
                        right: 2,
                        child: Icon(
                          CupertinoIcons.lock,
                          size: 16,
                          color: CupertinoAppColors.textSecondary,
                        ),
                      ),
                    if (isCompleted)
                      Positioned(
                        bottom: 2,
                        right: 2,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: CupertinoAppColors.successGreen,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            CupertinoIcons.check_mark,
                            size: 12,
                            color: CupertinoColors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 16),

              // Lesson Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            lesson.titleHindi,
                            style: CupertinoTheme.of(context)
                                .textTheme
                                .actionTextStyle,
                          ),
                        ),
                        if (isCompleted)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: CupertinoAppColors.successGreen,
                              borderRadius: CupertinoAppSpacing.borderRadiusMedium,
                            ),
                            child: Text(
                              'पूर्ण',
                              style: CupertinoTheme.of(context)
                                  .textTheme
                                  .tabLabelTextStyle
                                  .copyWith(
                                    color: CupertinoColors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lesson.titleJapanese,
                      style: CupertinoTheme.of(context)
                          .textTheme
                          .textStyle
                          .copyWith(
                            color: isUnlocked
                                ? CupertinoAppColors.primaryPurple
                                : CupertinoAppColors.textSecondary,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      lesson.description,
                      style: CupertinoTheme.of(context).textTheme.textStyle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Arrow Icon or Lock
              if (isUnlocked)
                const Icon(
                  CupertinoIcons.chevron_right,
                  size: 16,
                  color: CupertinoAppColors.textSecondary,
                )
              else
                Icon(
                  CupertinoIcons.lock,
                  size: 20,
                  color: CupertinoAppColors.textSecondary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

