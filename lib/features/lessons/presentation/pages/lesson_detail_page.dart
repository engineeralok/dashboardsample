import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../../../core/theme/cupertino_shadows.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/utils/haptic_feedback_utils.dart';
import '../blocs/lesson_bloc.dart';
import '../blocs/lesson_event.dart';
import '../blocs/lesson_state.dart';
import '../widgets/exercises/exercise_container.dart';

class LessonDetailPage extends StatelessWidget {
  final String lessonId;

  const LessonDetailPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<LessonBloc>()..add(LoadLessonById(lessonId)),
      child: LessonDetailPageContent(lessonId: lessonId),
    );
  }
}

class LessonDetailPageContent extends StatelessWidget {
  final String lessonId;

  const LessonDetailPageContent({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('पाठ विवरण'),
        leading: CupertinoNavigationBarBackButton(
          onPressed: () => context.pop(),
        ),
        backgroundColor: AppTheme.getNavigationBarBackground(brightness),
        border: AppTheme.getNavigationBarBorder(brightness),
      ),
      child: SafeArea(
        child: BlocConsumer<LessonBloc, LessonState>(
          listener: (context, state) {
            if (state is LessonCompleted) {
              HapticFeedbackUtils.successNotification();
              showCupertinoDialog(
                context: context,
                builder: (context) => CupertinoAlertDialog(
                  title: const Text('🎉 बधाई हो!'),
                  content: const Text('पाठ पूरा हुआ!'),
                  actions: [
                    CupertinoDialogAction(
                      child: const Text('ठीक है'),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              );
            }
          },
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
                      'पाठ लोड नहीं हो सका',
                      style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                    ),
                  ],
                ),
              );
            }

            if (state is LessonDetailLoaded) {
              final lesson = state.lesson;
              final colorScheme = CupertinoAppColors.getScheme(brightness);

              return Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: CupertinoAppSpacing.paddingAllLarge,
                      children: [
                        // Lesson Header
                        Container(
                          padding: CupertinoAppSpacing.paddingAllLarge,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                CupertinoAppColors.primaryPurple,
                                CupertinoAppColors.secondaryPink,
                              ],
                            ),
                            borderRadius: CupertinoAppSpacing.borderRadiusMedium,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lesson.titleHindi,
                                style: CupertinoTheme.of(context)
                                    .textTheme
                                    .navTitleTextStyle
                                    ?.copyWith(
                                      color: CupertinoColors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                lesson.titleJapanese,
                                style: CupertinoTheme.of(context)
                                    .textTheme
                                    .textStyle
                                    ?.copyWith(
                                      color: CupertinoColors.white.withOpacity(0.7),
                                    ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                lesson.description,
                                style: CupertinoTheme.of(context)
                                    .textTheme
                                    .textStyle
                                    ?.copyWith(
                                      color: CupertinoColors.white,
                                    ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Content Items
                        ...lesson.content.map((content) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: CupertinoAppSpacing.paddingAllLarge,
                            decoration: BoxDecoration(
                              color: colorScheme.cardBackground,
                              borderRadius: CupertinoAppSpacing.borderRadiusMedium,
                              boxShadow: CupertinoAppShadows.cardShadow,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Japanese Character
                                Center(
                                  child: Text(
                                    content.character,
                                    style: const TextStyle(
                                      fontSize: 72,
                                      fontWeight: FontWeight.bold,
                                      color: CupertinoAppColors.primaryPurple,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // Romanization
                                Row(
                                  children: [
                                    const Icon(
                                      CupertinoIcons.textformat,
                                      size: 20,
                                      color: CupertinoAppColors.textSecondary,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Romanization: ${content.romanization}',
                                      style: CupertinoTheme.of(context).textTheme.textStyle,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // Hindi Translation
                                Row(
                                  children: [
                                    const Icon(
                                      CupertinoIcons.globe,
                                      size: 20,
                                      color: CupertinoAppColors.textSecondary,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'हिंदी: ${content.hindi}',
                                      style: CupertinoTheme.of(context).textTheme.textStyle,
                                    ),
                                  ],
                                ),

                                if (content.example != null) ...[
                                  const SizedBox(height: 16),
                                  Container(
                                    height: 1,
                                    color: CupertinoAppColors.getScheme(CupertinoTheme.brightnessOf(context)).divider,
                                  ),
                                  const SizedBox(height: 16),

                                  // Example
                                  Row(
                                    children: [
                                      const Icon(
                                        CupertinoIcons.lightbulb,
                                        size: 20,
                                        color: CupertinoAppColors.warningOrange,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        'उदाहरण:',
                                        style: CupertinoTheme.of(context).textTheme.actionTextStyle,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    content.example!,
                                    style: CupertinoTheme.of(context)
                                        .textTheme
                                        .textStyle
                                        ?.copyWith(
                                          color: CupertinoAppColors.primaryPurple,
                                        ),
                                  ),
                                  if (content.exampleHindi != null) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      content.exampleHindi!,
                                      style: CupertinoTheme.of(context).textTheme.textStyle,
                                    ),
                                  ],
                                ],

                                // Practice Button (if exercises available)
                                if (content.exercises != null &&
                                    content.exercises!.isNotEmpty) ...[
                                  const SizedBox(height: 16),
                                  Container(
                                    height: 1,
                                    color: CupertinoAppColors.getScheme(CupertinoTheme.brightnessOf(context)).divider,
                                  ),
                                  const SizedBox(height: 16),
                                  SizedBox(
                                    width: double.infinity,
                                    child: CupertinoButton(
                                      color: CupertinoAppColors.secondaryPink,
                                      padding: CupertinoAppSpacing.buttonPadding,
                                      borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                                      onPressed: () {
                                        HapticFeedbackUtils.buttonTap();
                                        context.push(
                                          '/lessons/${lessonId}/exercise',
                                          extra: {
                                            'lessonContent': content,
                                          },
                                        );
                                      },
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Icon(
                                            CupertinoIcons.sportscourt,
                                            color: CupertinoColors.white,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'अभ्यास करें (${content.exercises!.length} प्रश्न)',
                                            style: const TextStyle(
                                              color: CupertinoColors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),

                  // Complete Button
                  Container(
                    padding: CupertinoAppSpacing.paddingAllLarge,
                    decoration: BoxDecoration(
                      color: colorScheme.secondarySystemBackground,
                      boxShadow: CupertinoAppShadows.navigationShadow,
                    ),
                    child: SafeArea(
                      top: false,
                      child: SizedBox(
                        width: double.infinity,
                        child: CupertinoButton(
                          color: AppTheme.primaryButtonColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                          onPressed: () {
                            HapticFeedbackUtils.buttonTap();
                            context.read<LessonBloc>().add(
                                  MarkLessonComplete(lessonId),
                                );
                            Future.delayed(const Duration(seconds: 1), () {
                              if (context.mounted) {
                                context.pop();
                              }
                            });
                          },
                          child: const Text(
                            'पाठ पूरा करें ✓',
                            style: TextStyle(color: CupertinoColors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

