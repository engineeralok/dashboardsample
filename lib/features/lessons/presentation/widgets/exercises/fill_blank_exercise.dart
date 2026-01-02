import 'package:flutter/cupertino.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/cupertino_colors.dart';
import '../../../../../core/theme/cupertino_spacing.dart';
import '../../../../../core/utils/haptic_feedback_utils.dart';
import '../../../data/models/exercise_model.dart';

class FillBlankExercise extends StatelessWidget {
  final ExerciseModel exercise;
  final Function(int) onAnswer;
  final bool showFeedback;
  final bool? isCorrect;
  final int? selectedAnswer;

  const FillBlankExercise({
    super.key,
    required this.exercise,
    required this.onAnswer,
    this.showFeedback = false,
    this.isCorrect,
    this.selectedAnswer,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);
    final isCorrectValue = isCorrect ?? false;

    return Column(
      children: [
        // Sentence with blank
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
            children: [
              Text(
                'खाली जगह भरें:',
                style: CupertinoTheme.of(context).textTheme.actionTextStyle?.copyWith(
                      color: CupertinoColors.white.withOpacity(0.7),
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                exercise.sentence ?? '',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                ),
              ),
              if (exercise.meaning != null) ...[
                const SizedBox(height: 12),
                Text(
                  exercise.meaning!,
                  style: CupertinoTheme.of(context).textTheme.textStyle?.copyWith(
                        color: CupertinoColors.white.withOpacity(0.7),
                      ),
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Options
        ...List.generate(
          exercise.options?.length ?? 0,
          (index) {
            final isSelected = selectedAnswer == index;
            final isThisCorrect = index == exercise.correctAnswer;

            Color? backgroundColor;
            Color? borderColor;

            if (showFeedback) {
              if (isThisCorrect) {
                backgroundColor = CupertinoAppColors.successGreen.withOpacity(0.1);
                borderColor = CupertinoAppColors.successGreen;
              } else if (isSelected && !isThisCorrect) {
                backgroundColor = CupertinoAppColors.errorRed.withOpacity(0.1);
                borderColor = CupertinoAppColors.errorRed;
              }
            } else if (isSelected) {
              backgroundColor = CupertinoAppColors.primaryPurple.withOpacity(0.1);
              borderColor = CupertinoAppColors.primaryPurple;
            }

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: !showFeedback
                    ? () {
                        HapticFeedbackUtils.buttonTap();
                        onAnswer(index);
                      }
                    : null,
                child: Container(
                  padding: CupertinoAppSpacing.paddingAllLarge,
                  decoration: BoxDecoration(
                    color: backgroundColor ?? colorScheme.cardBackground,
                    borderRadius: CupertinoAppSpacing.borderRadiusMedium,
                    border: Border.all(
                      color: borderColor ?? colorScheme.divider,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      exercise.options![index],
                      style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        // Feedback
        if (showFeedback && exercise.explanation != null) ...[
          const SizedBox(height: 16),
          Container(
            padding: CupertinoAppSpacing.paddingAllLarge,
            decoration: BoxDecoration(
              color: isCorrectValue
                  ? CupertinoAppColors.successGreen.withOpacity(0.1)
                  : CupertinoAppColors.warningOrange.withOpacity(0.1),
              borderRadius: CupertinoAppSpacing.borderRadiusMedium,
              border: Border.all(
                color: isCorrectValue
                    ? CupertinoAppColors.successGreen
                    : CupertinoAppColors.warningOrange,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  isCorrectValue
                      ? CupertinoIcons.check_mark_circled_solid
                      : CupertinoIcons.lightbulb,
                  color: isCorrectValue
                      ? CupertinoAppColors.successGreen
                      : CupertinoAppColors.warningOrange,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    exercise.explanation!,
                    style: CupertinoTheme.of(context).textTheme.textStyle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

