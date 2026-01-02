import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/level_unlock_service.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../../lessons/data/models/lesson_model.dart';
import '../../../progress/data/models/progress_model.dart';
import 'lesson_node_widget.dart';

class LearningPathWidget extends StatelessWidget {
  final List<LessonModel> lessons;
  final ProgressModel progress;
  final List<String> unlockedLevels;
  final Map<String, double> levelProgress;

  const LearningPathWidget({
    super.key,
    required this.lessons,
    required this.progress,
    required this.unlockedLevels,
    required this.levelProgress,
  });

  @override
  Widget build(BuildContext context) {
    // Group lessons by level and sort
    final lessonsByLevel = <String, List<LessonModel>>{};
    for (final lesson in lessons) {
      lessonsByLevel.putIfAbsent(lesson.level, () => []).add(lesson);
    }

    // Sort lessons within each level by category
    final categoryOrder = [
      AppConstants.categoryHiragana,
      AppConstants.categoryKatakana,
      AppConstants.categoryNumbers,
    ];

    for (final level in lessonsByLevel.keys) {
      lessonsByLevel[level]!.sort((a, b) {
        final aIndex = categoryOrder.indexOf(a.category);
        final bIndex = categoryOrder.indexOf(b.category);
        if (aIndex != bIndex) return aIndex.compareTo(bIndex);
        return a.id.compareTo(b.id);
      });
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Level sections
        ..._buildLevelSections(context, lessonsByLevel),
      ],
    );
  }

  List<Widget> _buildLevelSections(
    BuildContext context,
    Map<String, List<LessonModel>> lessonsByLevel,
  ) {
    final widgets = <Widget>[];
    final levels = [
      AppConstants.levelBeginner,
      AppConstants.levelIntermediate,
      AppConstants.levelAdvanced,
    ];

    for (int levelIndex = 0; levelIndex < levels.length; levelIndex++) {
      final level = levels[levelIndex];
      final levelLessons = lessonsByLevel[level] ?? [];
      if (levelLessons.isEmpty) continue;

      final isLevelUnlocked = unlockedLevels.contains(level);
      final progress = levelProgress[level] ?? 0.0;

      widgets.add(
        _buildLevelSection(
          context,
          level,
          levelLessons,
          isLevelUnlocked,
          progress,
          levelIndex == 0, // First level
        ),
      );
    }

    return widgets;
  }

  Widget _buildLevelSection(
    BuildContext context,
    String level,
    List<LessonModel> levelLessons,
    bool isLevelUnlocked,
    double progress,
    bool isFirstLevel,
  ) {
    final levelName = _getLevelName(level);
    final levelEmoji = _getLevelEmoji(level);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Level Header
        Padding(
          padding: CupertinoAppSpacing.paddingHorizontalLarge.copyWith(
            top: CupertinoAppSpacing.md,
            bottom: CupertinoAppSpacing.md,
          ),
          child: Row(
            children: [
              Container(
                padding: CupertinoAppSpacing.paddingAllSmall,
                decoration: BoxDecoration(
                  color: isLevelUnlocked
                      ? CupertinoAppColors.primaryPurple.withOpacity(0.2)
                      : CupertinoAppColors.getScheme(CupertinoTheme.brightnessOf(context)).cardBackground,
                  borderRadius: CupertinoAppSpacing.borderRadiusMedium,
                ),
                child: Text(
                  levelEmoji,
                  style: const TextStyle(fontSize: 24),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      levelName,
                      style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: Container(
                              height: 6,
                              decoration: BoxDecoration(
                                color: CupertinoAppColors.getScheme(CupertinoTheme.brightnessOf(context)).divider,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: FractionallySizedBox(
                                alignment: Alignment.centerLeft,
                                widthFactor: progress,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isLevelUnlocked
                                        ? CupertinoAppColors.successGreen
                                        : CupertinoAppColors.textSecondary,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${(progress * 100).toInt()}%',
                          style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Lessons Path
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: CupertinoAppSpacing.paddingHorizontalLarge,
          child: Row(
            children: [
              for (int i = 0; i < levelLessons.length; i++) ...[
                _buildLessonNode(context, levelLessons[i], isLevelUnlocked),
                if (i < levelLessons.length - 1) _buildConnectionLine(),
              ],
            ],
          ),
        ),

        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildLessonNode(
    BuildContext context,
    LessonModel lesson,
    bool isLevelUnlocked,
  ) {
    final isUnlocked = LevelUnlockService.isLessonUnlocked(
      lesson,
      progress,
      lessons,
    );
    final isCompleted = progress.completedLessons.contains(lesson.id);
    
    // Determine if this is the current lesson (first incomplete unlocked lesson)
    final allLessons = lessons;
    final currentLessonIndex = allLessons.indexWhere(
      (l) => !progress.completedLessons.contains(l.id) &&
          LevelUnlockService.isLessonUnlocked(l, progress, lessons),
    );
    final isCurrent = currentLessonIndex >= 0 &&
        allLessons[currentLessonIndex].id == lesson.id;

    return LessonNodeWidget(
      lesson: lesson,
      progress: progress,
      isUnlocked: isUnlocked && isLevelUnlocked,
      isCompleted: isCompleted,
      isCurrent: isCurrent,
      onTap: (isUnlocked && isLevelUnlocked)
          ? () {
              context.push('/lessons/${lesson.id}');
            }
          : null,
    );
  }

  Widget _buildConnectionLine() {
    return Container(
      width: 40,
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            CupertinoAppColors.primaryPurple.withOpacity(0.5),
            CupertinoAppColors.secondaryPink.withOpacity(0.5),
          ],
        ),
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }

  String _getLevelName(String level) {
    switch (level) {
      case AppConstants.levelBeginner:
        return 'शुरुआती (Beginner)';
      case AppConstants.levelIntermediate:
        return 'मध्यवर्ती (Intermediate)';
      case AppConstants.levelAdvanced:
        return 'उन्नत (Advanced)';
      default:
        return level;
    }
  }

  String _getLevelEmoji(String level) {
    switch (level) {
      case AppConstants.levelBeginner:
        return '🌱';
      case AppConstants.levelIntermediate:
        return '🌿';
      case AppConstants.levelAdvanced:
        return '🌳';
      default:
        return '📚';
    }
  }
}

