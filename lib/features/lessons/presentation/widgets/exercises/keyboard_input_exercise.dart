import 'package:flutter/cupertino.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/cupertino_colors.dart';
import '../../../../../core/theme/cupertino_spacing.dart';
import '../../../../../core/utils/haptic_feedback_utils.dart';
import '../../../data/models/exercise_model.dart';

class KeyboardInputExercise extends StatefulWidget {
  final ExerciseModel exercise;
  final Function(String) onAnswer;
  final bool showFeedback;
  final bool? isCorrect;

  const KeyboardInputExercise({
    super.key,
    required this.exercise,
    required this.onAnswer,
    this.showFeedback = false,
    this.isCorrect,
  });

  @override
  State<KeyboardInputExercise> createState() => _KeyboardInputExerciseState();
}

class _KeyboardInputExerciseState extends State<KeyboardInputExercise> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void checkAnswer() {
    if (widget.showFeedback) return;

    final userInput = _controller.text.trim();
    HapticFeedbackUtils.buttonTap();
    widget.onAnswer(userInput);
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);
    final isCorrect = widget.isCorrect ?? false;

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
          child: Column(
            children: [
              Text(
                widget.exercise.instruction ?? 'रोमाजी टाइप करें',
                style: CupertinoTheme.of(context).textTheme.navTitleTextStyle?.copyWith(
                      color: CupertinoColors.white,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                widget.exercise.character ?? '',
                style: const TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 32),

        // Input Field
        Padding(
          padding: CupertinoAppSpacing.paddingHorizontalLarge,
          child: Container(
            decoration: AppTheme.getTextFieldDecoration(brightness),
            child: CupertinoTextField(
              controller: _controller,
              enabled: !widget.showFeedback,
              textAlign: TextAlign.center,
              placeholder: 'यहाँ टाइप करें...',
              style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
              padding: CupertinoAppSpacing.textFieldPadding,
              decoration: BoxDecoration(
                color: colorScheme.cardBackground,
                borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                border: Border.all(
                  color: widget.showFeedback
                      ? (isCorrect
                          ? CupertinoAppColors.successGreen
                          : CupertinoAppColors.errorRed)
                      : colorScheme.divider,
                  width: 2,
                ),
              ),
              onSubmitted: (_) => checkAnswer(),
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Submit Button
        if (!widget.showFeedback)
          Padding(
            padding: CupertinoAppSpacing.paddingHorizontalLarge,
            child: SizedBox(
              width: double.infinity,
              child: CupertinoButton(
                color: _controller.text.isNotEmpty
                    ? AppTheme.primaryButtonColor
                    : CupertinoAppColors.inactiveGray.withOpacity(0.5),
                padding: const EdgeInsets.symmetric(vertical: 16),
                borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                onPressed: _controller.text.isNotEmpty ? checkAnswer : null,
                child: const Text(
                  'जांचें',
                  style: TextStyle(color: CupertinoColors.white),
                ),
              ),
            ),
          ),

        // Feedback
        if (widget.showFeedback) ...[
          const SizedBox(height: 16),
          Container(
            margin: CupertinoAppSpacing.marginHorizontalLarge,
            padding: CupertinoAppSpacing.paddingAllLarge,
            decoration: BoxDecoration(
              color: isCorrect
                  ? CupertinoAppColors.successGreen.withOpacity(0.1)
                  : CupertinoAppColors.errorRed.withOpacity(0.1),
              borderRadius: CupertinoAppSpacing.borderRadiusMedium,
              border: Border.all(
                color: isCorrect
                    ? CupertinoAppColors.successGreen
                    : CupertinoAppColors.errorRed,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isCorrect
                      ? CupertinoIcons.check_mark_circled_solid
                      : CupertinoIcons.xmark_circle_fill,
                  color: isCorrect
                      ? CupertinoAppColors.successGreen
                      : CupertinoAppColors.errorRed,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isCorrect ? '🎉 बिल्कुल सही!' : '❌ गलत',
                        style: CupertinoTheme.of(context).textTheme.actionTextStyle,
                      ),
                      if (!isCorrect) ...[
                        const SizedBox(height: 8),
                        Text(
                          'सही जवाब: ${widget.exercise.romaji}',
                          style: CupertinoTheme.of(context).textTheme.textStyle,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],

        // Hint
        if (!widget.showFeedback) ...[
          const SizedBox(height: 16),
          Padding(
            padding: CupertinoAppSpacing.paddingHorizontalLarge,
            child: Text(
              'इस अक्षर को रोमाजी (अंग्रेज़ी अक्षर) में टाइप करें',
              style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ],
    );
  }
}

