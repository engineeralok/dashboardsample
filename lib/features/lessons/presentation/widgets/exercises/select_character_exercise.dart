import 'package:flutter/cupertino.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/cupertino_colors.dart';
import '../../../../../core/theme/cupertino_spacing.dart';
import '../../../../../core/utils/haptic_feedback_utils.dart';
import '../../../data/models/exercise_model.dart';

class SelectCharacterExercise extends StatefulWidget {
  final ExerciseModel exercise;
  final Function(String) onAnswer;

  const SelectCharacterExercise({
    super.key,
    required this.exercise,
    required this.onAnswer,
  });

  @override
  State<SelectCharacterExercise> createState() =>
      _SelectCharacterExerciseState();
}

class _SelectCharacterExerciseState extends State<SelectCharacterExercise> {
  String? selectedCharacter;
  bool answered = false;

  void onCharacterTap(String character) {
    if (answered) return;

    HapticFeedbackUtils.buttonTap();
    setState(() {
      selectedCharacter = character;
      answered = true;
    });

    widget.onAnswer(character);
  }

  @override
  Widget build(BuildContext context) {
    final word = widget.exercise.word ?? '';
    final characters = word.characters.toList();
    final targetChar = widget.exercise.targetCharacter;
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);
    final isCorrectAnswer = selectedCharacter == targetChar;

    return Column(
      children: [
        // Instruction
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
          child: Text(
            widget.exercise.instruction ?? 'सही अक्षर चुनें',
            style: CupertinoTheme.of(context).textTheme.navTitleTextStyle?.copyWith(
                  color: CupertinoColors.white,
                ),
            textAlign: TextAlign.center,
          ),
        ),

        const SizedBox(height: 32),

        // Word with selectable characters
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: characters.map((char) {
            final isSelected = selectedCharacter == char;
            final isCorrect = char == targetChar;

            Color? backgroundColor;
            Color? borderColor;

            if (answered) {
              if (isCorrect) {
                backgroundColor = CupertinoAppColors.successGreen.withOpacity(0.2);
                borderColor = CupertinoAppColors.successGreen;
              } else if (isSelected && !isCorrect) {
                backgroundColor = CupertinoAppColors.errorRed.withOpacity(0.2);
                borderColor = CupertinoAppColors.errorRed;
              }
            } else if (isSelected) {
              backgroundColor = CupertinoAppColors.primaryPurple.withOpacity(0.2);
              borderColor = CupertinoAppColors.primaryPurple;
            }

            return GestureDetector(
              onTap: () => onCharacterTap(char),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                width: 80,
                height: 100,
                decoration: BoxDecoration(
                  color: backgroundColor ?? colorScheme.cardBackground,
                  borderRadius: CupertinoAppSpacing.borderRadiusMedium,
                  border: Border.all(
                    color: borderColor ?? colorScheme.divider,
                    width: 3,
                  ),
                ),
                child: Center(
                  child: Text(
                    char,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: answered && isCorrect
                          ? CupertinoAppColors.successGreen
                          : colorScheme.primaryText,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 32),

        // Feedback
        if (answered)
          Container(
            padding: CupertinoAppSpacing.paddingAllLarge,
            decoration: BoxDecoration(
              color: isCorrectAnswer
                  ? CupertinoAppColors.successGreen.withOpacity(0.1)
                  : CupertinoAppColors.errorRed.withOpacity(0.1),
              borderRadius: CupertinoAppSpacing.borderRadiusMedium,
              border: Border.all(
                color: isCorrectAnswer
                    ? CupertinoAppColors.successGreen
                    : CupertinoAppColors.errorRed,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isCorrectAnswer
                      ? CupertinoIcons.check_mark_circled_solid
                      : CupertinoIcons.xmark_circle_fill,
                  color: isCorrectAnswer
                      ? CupertinoAppColors.successGreen
                      : CupertinoAppColors.errorRed,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    isCorrectAnswer
                        ? '🎉 बिल्कुल सही!'
                        : 'सही अक्षर: $targetChar',
                    style: CupertinoTheme.of(context).textTheme.textStyle,
                  ),
                ),
              ],
            ),
          )
        else
          Text(
            'शब्द में से सही अक्षर को टैप करें',
            style: CupertinoTheme.of(context).textTheme.textStyle?.copyWith(
                  color: CupertinoAppColors.textSecondary,
                ),
          ),
      ],
    );
  }
}

