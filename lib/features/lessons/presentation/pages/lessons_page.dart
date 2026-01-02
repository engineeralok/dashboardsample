import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/services/level_unlock_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';
import '../blocs/lesson_bloc.dart';
import '../blocs/lesson_event.dart';
import '../blocs/lesson_state.dart';
import '../widgets/lesson_card.dart';

class LessonsPage extends StatelessWidget {
  const LessonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LessonBloc>()..add(LoadAllLessons()),
      child: const LessonsPageContent(),
    );
  }
}

class LessonsPageContent extends StatelessWidget {
  const LessonsPageContent({super.key});

  String _getLevelHindi(String level) {
    switch (level) {
      case 'beginner':
        return 'शुरुआती';
      case 'intermediate':
        return 'मध्यवर्ती';
      case 'advanced':
        return 'उन्नत';
      default:
        return 'शुरुआती';
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('पाठ (Lessons)'),
        leading: CupertinoNavigationBarBackButton(
          onPressed: () => context.pop(),
        ),
        backgroundColor: AppTheme.getNavigationBarBackground(brightness),
        border: AppTheme.getNavigationBarBorder(brightness),
      ),
      child: Column(
        children: [
          Expanded(
            child: SafeArea(
              child: BlocBuilder<LessonBloc, LessonState>(
                builder: (context, state) {
            if (state is LessonLoading) {
              return const Center(
                child: CupertinoActivityIndicator(
                  radius: AppDimensions.activityIndicatorRadius,
                ),
              );
            }

            if (state is LessonError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      CupertinoIcons.exclamationmark_circle,
                      size: 64,
                      color: CupertinoAppColors.errorRed,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'पाठ लोड नहीं हो सके',
                      style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: CupertinoAppSpacing.paddingHorizontalLarge,
                      child: Text(
                        state.message,
                        style: CupertinoTheme.of(context).textTheme.textStyle,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (state is AllLessonsLoaded) {
              if (state.allLessons.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        CupertinoIcons.book,
                        size: 64,
                        color: CupertinoAppColors.textSecondary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'कोई पाठ उपलब्ध नहीं',
                        style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                      ),
                    ],
                  ),
                );
              }

              // Group lessons by level
              final lessonsByLevel = <String, List<dynamic>>{};
              for (final lesson in state.allLessons) {
                lessonsByLevel.putIfAbsent(lesson.level, () => []).add(lesson);
              }

              final colorScheme = CupertinoAppColors.getScheme(brightness);

              return ListView.builder(
                padding: CupertinoAppSpacing.paddingAll,
                itemCount: lessonsByLevel.length,
                itemBuilder: (context, index) {
                  final level = lessonsByLevel.keys.elementAt(index);
                  final levelLessons = lessonsByLevel[level]!;
                  final isLevelUnlocked = LevelUnlockService.isLevelUnlocked(
                    level,
                    state.progress,
                    state.allLessons,
                  );
                  final levelProgress = LevelUnlockService.getLevelProgress(
                    level,
                    state.progress,
                    state.allLessons,
                  );

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Level Header
                      Padding(
                        padding: CupertinoAppSpacing.paddingVertical,
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _getLevelHindi(level),
                                    style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(4),
                                          child: Container(
                                            height: 6,
                                            decoration: BoxDecoration(
                                              color: colorScheme.divider,
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            child: FractionallySizedBox(
                                              alignment: Alignment.centerLeft,
                                              widthFactor: levelProgress,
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
                                        '${(levelProgress * 100).toInt()}%',
                                        style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            if (!isLevelUnlocked)
                              Container(
                                padding: CupertinoAppSpacing.paddingAllSmall,
                                decoration: BoxDecoration(
                                  color: colorScheme.cardBackground,
                                  borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                                ),
                                child: const Icon(
                                  CupertinoIcons.lock,
                                  color: CupertinoAppColors.textSecondary,
                                ),
                              ),
                          ],
                        ),
                      ),

                      // Lessons in this level
                      ...levelLessons.map((lesson) {
                        final isUnlocked = isLevelUnlocked &&
                            LevelUnlockService.isLessonUnlocked(
                              lesson,
                              state.progress,
                              state.allLessons,
                            );
                        final isCompleted =
                            state.progress.completedLessons.contains(lesson.id);

                        return LessonCard(
                          lesson: lesson,
                          isUnlocked: isUnlocked,
                          isCompleted: isCompleted,
                          onTap: isUnlocked
                              ? () {
                                  context.push('/lessons/${lesson.id}');
                                }
                              : null,
                        );
                      }),
                    ],
                  );
                },
              );
            }

                  return const Center(
                    child: Text('पाठ लोड करने के लिए स्तर चुनें'),
                  );
                },
              ),
            ),
          ),
          const BottomNavBar(currentItem: NavItem.lessons),
        ],
      ),
    );
  }
}
