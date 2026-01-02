import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/di/injection.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/cupertino_colors.dart';
import '../../../../../core/theme/cupertino_spacing.dart';
import '../../../../../core/theme/cupertino_shadows.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/utils/haptic_feedback_utils.dart';
import '../../../data/models/exercise_model.dart';
import '../../../data/models/lesson_model.dart';
import '../../../../progress/data/repositories/progress_repository.dart';
import '../../blocs/exercise_bloc.dart';
import '../../blocs/exercise_event.dart';
import '../../blocs/exercise_state.dart';
import 'multiple_choice_exercise.dart';
import 'matching_exercise.dart';
import 'fill_blank_exercise.dart';
import 'select_character_exercise.dart';
import 'keyboard_input_exercise.dart';

class ExerciseContainer extends StatelessWidget {
  final LessonContent lessonContent;
  final VoidCallback onComplete;

  const ExerciseContainer({
    super.key,
    required this.lessonContent,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<ExerciseBloc>()
            ..add(LoadExercises(lessonContent.exercises ?? [])),
      child: ExerciseContainerContent(
        lessonContent: lessonContent,
        onComplete: onComplete,
      ),
    );
  }
}

class ExerciseContainerContent extends StatelessWidget {
  final LessonContent lessonContent;
  final VoidCallback onComplete;

  const ExerciseContainerContent({
    super.key,
    required this.lessonContent,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('${lessonContent.character} - अभ्यास'),
        leading: CupertinoNavigationBarBackButton(
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: AppTheme.getNavigationBarBackground(brightness),
        border: AppTheme.getNavigationBarBorder(brightness),
      ),
      child: SafeArea(
        child: BlocConsumer<ExerciseBloc, ExerciseState>(
          listener: (context, state) {
            if (state is ExerciseCompleted) {
              _showCompletionDialog(context, state);
            }
          },
          builder: (context, state) {
            if (state is ExerciseLoading) {
              return const Center(
                child: CupertinoActivityIndicator(
                  radius: AppDimensions.activityIndicatorRadius,
                ),
              );
            }

            if (state is ExerciseError) {
              return Center(
                child: Text(
                  state.message,
                  style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                ),
              );
            }

            if (state is ExerciseInProgress) {
              final exercise = state.exercises[state.currentIndex];
              final progress = state.currentIndex + 1;
              final total = state.exercises.length;
              final colorScheme = CupertinoAppColors.getScheme(brightness);

              return Column(
                children: [
                  // Progress Bar
                  Container(
                    padding: CupertinoAppSpacing.paddingAll,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'प्रश्न $progress / $total',
                              style: CupertinoTheme.of(
                                context,
                              ).textTheme.actionTextStyle,
                            ),
                            Text(
                              'स्कोर: ${state.score}',
                              style: CupertinoTheme.of(context)
                                  .textTheme
                                  .actionTextStyle
                                  ?.copyWith(
                                    color: CupertinoAppColors.primaryPurple,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                          child: Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: colorScheme.divider,
                              borderRadius:
                                  CupertinoAppSpacing.borderRadiusSmall,
                            ),
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: progress / total,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: CupertinoAppColors.primaryPurple,
                                  borderRadius:
                                      CupertinoAppSpacing.borderRadiusSmall,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Exercise Content
                  Expanded(
                    child: SingleChildScrollView(
                      padding: CupertinoAppSpacing.paddingAllLarge,
                      child: _buildExercise(context, exercise, state),
                    ),
                  ),

                  // Next Button (shown after feedback)
                  if (state.showFeedback)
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
                              context.read<ExerciseBloc>().add(NextExercise());
                            },
                            child: Text(
                              progress < total ? 'अगला ▶' : 'समाप्त करें',
                              style: const TextStyle(
                                color: CupertinoColors.white,
                              ),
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

  Widget _buildExercise(
    BuildContext context,
    ExerciseModel exercise,
    ExerciseInProgress state,
  ) {
    switch (exercise.type) {
      case ExerciseType.multipleChoiceVisual:
      case ExerciseType.multipleChoiceMeaning:
        return MultipleChoiceExercise(
          exercise: exercise,
          onAnswer: (index) {
            context.read<ExerciseBloc>().add(AnswerExercise(index));
          },
          showFeedback: state.showFeedback,
          isCorrect: state.isCorrect,
          selectedAnswer: state.selectedAnswer is int
              ? state.selectedAnswer as int
              : null,
        );

      case ExerciseType.matching:
        return MatchingExercise(
          exercise: exercise,
          onAnswer: (matches) {
            context.read<ExerciseBloc>().add(AnswerExercise(matches));
          },
        );

      case ExerciseType.fillBlank:
        return FillBlankExercise(
          exercise: exercise,
          onAnswer: (index) {
            context.read<ExerciseBloc>().add(AnswerExercise(index));
          },
          showFeedback: state.showFeedback,
          isCorrect: state.isCorrect,
          selectedAnswer: state.selectedAnswer is int
              ? state.selectedAnswer as int
              : null,
        );

      case ExerciseType.selectCharacter:
        return SelectCharacterExercise(
          exercise: exercise,
          onAnswer: (character) {
            context.read<ExerciseBloc>().add(AnswerExercise(character));
          },
        );

      case ExerciseType.writingKeyboard:
        return KeyboardInputExercise(
          exercise: exercise,
          onAnswer: (input) {
            context.read<ExerciseBloc>().add(AnswerExercise(input));
          },
          showFeedback: state.showFeedback,
          isCorrect: state.isCorrect,
        );

      case ExerciseType.writingStroke:
        // For now, show a simplified version
        return Center(
          child: Column(
            children: [
              Text(
                'लिखने का अभ्यास',
                style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
              ),
              const SizedBox(height: 24),
              Text(
                exercise.character ?? '',
                style: const TextStyle(fontSize: 120),
              ),
              const SizedBox(height: 24),
              CupertinoButton(
                color: AppTheme.primaryButtonColor,
                onPressed: () {
                  HapticFeedbackUtils.buttonTap();
                  context.read<ExerciseBloc>().add(const AnswerExercise(true));
                },
                child: const Text(
                  'अभ्यास पूरा हुआ',
                  style: TextStyle(color: CupertinoColors.white),
                ),
              ),
            ],
          ),
        );
    }
  }

  void _showCompletionDialog(BuildContext context, ExerciseCompleted state) {
    final percentage = (state.accuracy * 100).toStringAsFixed(0);

    // Save exercise score to progress
    getIt<ProgressRepository>().saveExerciseScore(
      characterId: lessonContent.character,
      totalExercises: state.totalExercises,
      correctAnswers: state.score,
    );

    HapticFeedbackUtils.successNotification();

    showCupertinoDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: const Text('🎉 बधाई हो!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: CupertinoAppColors.successGreen.withOpacity(0.2),
              ),
              child: const Icon(
                CupertinoIcons.star_fill,
                size: 50,
                color: CupertinoAppColors.successGreen,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'आपने ${state.score} / ${state.totalExercises} सही किए',
              style: CupertinoTheme.of(context).textTheme.actionTextStyle,
            ),
            const SizedBox(height: 8),
            Text(
              '$percentage% स्कोर',
              style: CupertinoTheme.of(context).textTheme.navTitleTextStyle
                  ?.copyWith(color: CupertinoAppColors.primaryPurple),
            ),
          ],
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              Navigator.of(context).pop();
              onComplete();
            },
            child: const Text('वापस जाएं'),
          ),
        ],
      ),
    );
  }
}
