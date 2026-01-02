import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../../../core/utils/haptic_feedback_utils.dart';

class QuizResultPage extends StatelessWidget {
  final int score;
  final int total;

  const QuizResultPage({
    super.key,
    required this.score,
    required this.total,
  });

  String _getResultMessage() {
    final percentage = (score / total) * 100;
    if (percentage >= 90) {
      return 'शानदार! 🎉';
    } else if (percentage >= 70) {
      return 'बहुत अच्छा! 👏';
    } else if (percentage >= 50) {
      return 'अच्छा प्रयास! 👍';
    } else {
      return 'अभ्यास करते रहें! 💪';
    }
  }

  Color _getResultColor() {
    final percentage = (score / total) * 100;
    if (percentage >= 70) {
      return CupertinoAppColors.successGreen;
    } else if (percentage >= 50) {
      return CupertinoAppColors.warningOrange;
    } else {
      return CupertinoAppColors.errorRed;
    }
  }

  @override
  Widget build(BuildContext context) {
    final percentage = ((score / total) * 100).toStringAsFixed(0);
    final resultColor = _getResultColor();

    return CupertinoPageScaffold(
      child: SafeArea(
        child: Padding(
          padding: CupertinoAppSpacing.paddingAllLarge,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Result Icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: resultColor.withOpacity(0.2),
                ),
                child: Icon(
                  CupertinoIcons.star_fill,
                  size: 64,
                  color: resultColor,
                ),
              ),

              const SizedBox(height: 32),

              // Result Message
              Text(
                _getResultMessage(),
                style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              // Score Card
              Container(
                padding: CupertinoAppSpacing.paddingAllXL,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      resultColor,
                      resultColor.withOpacity(0.8),
                    ],
                  ),
                  borderRadius: CupertinoAppSpacing.borderRadiusLarge,
                ),
                child: Column(
                  children: [
                    Text(
                      'आपका स्कोर',
                      style: CupertinoTheme.of(context).textTheme.actionTextStyle?.copyWith(
                            color: CupertinoColors.white,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '$score',
                          style: const TextStyle(
                            fontSize: 72,
                            fontWeight: FontWeight.bold,
                            color: CupertinoColors.white,
                          ),
                        ),
                        Text(
                          ' / $total',
                          style: CupertinoTheme.of(context)
                              .textTheme
                              .navTitleTextStyle
                              ?.copyWith(
                                color: CupertinoColors.white.withOpacity(0.7),
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$percentage%',
                      style: CupertinoTheme.of(context).textTheme.navTitleTextStyle?.copyWith(
                            color: CupertinoColors.white,
                          ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 48),

              // Buttons
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: AppTheme.primaryButtonColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                  onPressed: () {
                    HapticFeedbackUtils.buttonTap();
                    context.go('/');
                  },
                  child: const Text(
                    'होम पर जाएं',
                    style: TextStyle(color: CupertinoColors.white),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: CupertinoAppColors.tertiaryTeal,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                  onPressed: () {
                    HapticFeedbackUtils.buttonTap();
                    context.go('/progress');
                  },
                  child: const Text(
                    'प्रगति देखें',
                    style: TextStyle(color: CupertinoColors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

