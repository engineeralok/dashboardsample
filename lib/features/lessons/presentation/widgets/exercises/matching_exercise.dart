import 'package:flutter/cupertino.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/cupertino_colors.dart';
import '../../../../../core/theme/cupertino_spacing.dart';
import '../../../../../core/utils/haptic_feedback_utils.dart';
import '../../../data/models/exercise_model.dart';

class MatchingExercise extends StatefulWidget {
  final ExerciseModel exercise;
  final Function(List<int>) onAnswer;

  const MatchingExercise({
    super.key,
    required this.exercise,
    required this.onAnswer,
  });

  @override
  State<MatchingExercise> createState() => _MatchingExerciseState();
}

class _MatchingExerciseState extends State<MatchingExercise> {
  List<int?> matches = [];
  int? selectedLeft;

  @override
  void initState() {
    super.initState();
    matches = List.filled(widget.exercise.pairs?.length ?? 0, null);
  }

  void onLeftTap(int index) {
    HapticFeedbackUtils.selectionClick();
    setState(() {
      if (selectedLeft == index) {
        selectedLeft = null;
      } else {
        selectedLeft = index;
      }
    });
  }

  void onRightTap(int index) {
    if (selectedLeft != null) {
      HapticFeedbackUtils.buttonTap();
      setState(() {
        matches[selectedLeft!] = index;
        selectedLeft = null;
      });

      // Check if all matches are complete
      if (!matches.contains(null)) {
        widget.onAnswer(matches.cast<int>());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final pairs = widget.exercise.pairs ?? [];
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);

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
            widget.exercise.instruction ?? 'सही जोड़े बनाएं:',
            style: CupertinoTheme.of(context).textTheme.navTitleTextStyle?.copyWith(
                  color: CupertinoColors.white,
                ),
            textAlign: TextAlign.center,
          ),
        ),

        const SizedBox(height: 24),

        // Matching pairs
        Row(
          children: [
            // Left column
            Expanded(
              child: Column(
                children: List.generate(pairs.length, (index) {
                  final isSelected = selectedLeft == index;
                  final isMatched = matches[index] != null;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: GestureDetector(
                      onTap: !isMatched ? () => onLeftTap(index) : null,
                      child: Container(
                        padding: CupertinoAppSpacing.paddingAll,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? CupertinoAppColors.primaryPurple.withOpacity(0.2)
                              : isMatched
                                  ? CupertinoAppColors.successGreen.withOpacity(0.1)
                                  : colorScheme.cardBackground,
                          borderRadius: CupertinoAppSpacing.borderRadiusMedium,
                          border: Border.all(
                            color: isSelected
                                ? CupertinoAppColors.primaryPurple
                                : isMatched
                                    ? CupertinoAppColors.successGreen
                                    : colorScheme.divider,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            pairs[index].left,
                            style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(width: 16),

            // Right column
            Expanded(
              child: Column(
                children: List.generate(pairs.length, (index) {
                  final isMatched = matches.contains(index);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: GestureDetector(
                      onTap: selectedLeft != null && !isMatched
                          ? () => onRightTap(index)
                          : null,
                      child: Container(
                        padding: CupertinoAppSpacing.paddingAll,
                        decoration: BoxDecoration(
                          color: isMatched
                              ? CupertinoAppColors.successGreen.withOpacity(0.1)
                              : colorScheme.cardBackground,
                          borderRadius: CupertinoAppSpacing.borderRadiusMedium,
                          border: Border.all(
                            color: isMatched
                                ? CupertinoAppColors.successGreen
                                : colorScheme.divider,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            pairs[index].right,
                            style: CupertinoTheme.of(context).textTheme.textStyle,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Hint
        if (selectedLeft == null)
          Text(
            'बाईं ओर से एक अक्षर चुनें, फिर दाईं ओर से उसका मतलब चुनें',
            style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle,
            textAlign: TextAlign.center,
          )
        else
          Text(
            'अब दाईं ओर से सही मतलब चुनें',
            style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle?.copyWith(
                  color: CupertinoAppColors.primaryPurple,
                ),
            textAlign: TextAlign.center,
          ),
      ],
    );
  }
}

