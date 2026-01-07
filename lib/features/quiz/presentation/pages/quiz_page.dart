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
import '../blocs/quiz_bloc.dart';
import '../blocs/quiz_event.dart';
import '../blocs/quiz_state.dart';

class QuizPage extends StatelessWidget {
  final String level;
  final String category;

  const QuizPage({super.key, required this.level, required this.category});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<QuizBloc>()..add(LoadQuizSet(level, category)),
      child: const QuizPageContent(),
    );
  }
}

class QuizPageContent extends StatelessWidget {
  const QuizPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('क्विज़'),
        leading: CupertinoNavigationBarBackButton(
          onPressed: () => context.pop(),
        ),
        backgroundColor: AppTheme.getNavigationBarBackground(brightness),
        border: AppTheme.getNavigationBarBorder(brightness),
      ),
      child: SafeArea(
        child: BlocConsumer<QuizBloc, QuizState>(
          listener: (context, state) {
            if (state is QuizCompleted) {
              // Navigate to results page
              context.pushReplacement(
                '/quiz/result?score=${state.score}&total=${state.quizSet.questions.length}',
              );
            }
          },
          builder: (context, state) {
            if (state is QuizLoading) {
              return const Center(
                child: CupertinoActivityIndicator(
                  radius: AppDimensions.activityIndicatorRadius,
                ),
              );
            }

            if (state is QuizError) {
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
                      'क्विज़ लोड नहीं हो सका',
                      style: CupertinoTheme.of(
                        context,
                      ).textTheme.navTitleTextStyle,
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

            if (state is QuizInProgress) {
              final question =
                  state.quizSet.questions[state.currentQuestionIndex];
              final progress = state.currentQuestionIndex + 1;
              final total = state.quizSet.questions.length;
              final colorScheme = CupertinoAppColors.getScheme(brightness);

              return Column(
                children: [
                  // Progress Bar
                  Container(
                    padding: CupertinoAppSpacing.paddingHorizontalLarge
                        .copyWith(
                          top: CupertinoAppSpacing.md,
                          bottom: CupertinoAppSpacing.md,
                        ),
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
                                  .copyWith(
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

                  // Question and Options
                  Expanded(
                    child: ListView(
                      padding: CupertinoAppSpacing.paddingAllLarge,
                      children: [
                        // Question Card
                        Container(
                          padding: CupertinoAppSpacing.paddingAllLarge,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                CupertinoAppColors.primaryPurple,
                                CupertinoAppColors.secondaryPink,
                              ],
                            ),
                            borderRadius:
                                CupertinoAppSpacing.borderRadiusMedium,
                          ),
                          child: Text(
                            question.question,
                            style: CupertinoTheme.of(context)
                                .textTheme
                                .navTitleTextStyle
                                .copyWith(color: CupertinoColors.white),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Options
                        ...List.generate(question.options.length, (index) {
                          final isSelected = state.selectedAnswer == index;
                          final showAnswer = state.showAnswer;
                          final isCorrect = index == question.correctAnswer;

                          Color? backgroundColor;
                          Color? borderColor;

                          if (showAnswer) {
                            if (isCorrect) {
                              backgroundColor = CupertinoAppColors.successGreen
                                  .withAlpha(10);
                              borderColor = CupertinoAppColors.successGreen;
                            } else if (isSelected && !isCorrect) {
                              backgroundColor = CupertinoAppColors.errorRed
                                  .withAlpha(10);
                              borderColor = CupertinoAppColors.errorRed;
                            }
                          } else if (isSelected) {
                            backgroundColor = CupertinoAppColors.primaryPurple
                                .withAlpha(10);
                            borderColor = CupertinoAppColors.primaryPurple;
                          }

                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: GestureDetector(
                              onTap: !showAnswer
                                  ? () {
                                      HapticFeedbackUtils.buttonTap();
                                      context.read<QuizBloc>().add(
                                        AnswerQuestion(index),
                                      );
                                    }
                                  : null,
                              child: Container(
                                padding: CupertinoAppSpacing.paddingAllLarge,
                                decoration: BoxDecoration(
                                  color:
                                      backgroundColor ??
                                      colorScheme.cardBackground,
                                  borderRadius:
                                      CupertinoAppSpacing.borderRadiusMedium,
                                  border: Border.all(
                                    color: borderColor ?? colorScheme.divider,
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color:
                                            borderColor ?? colorScheme.divider,
                                      ),
                                      child: Center(
                                        child: Text(
                                          String.fromCharCode(65 + index),
                                          style: const TextStyle(
                                            color: CupertinoColors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Text(
                                        question.options[index],
                                        style: CupertinoTheme.of(
                                          context,
                                        ).textTheme.textStyle,
                                      ),
                                    ),
                                    if (showAnswer && isCorrect)
                                      const Icon(
                                        CupertinoIcons.check_mark_circled_solid,
                                        color: CupertinoAppColors.successGreen,
                                      ),
                                    if (showAnswer && isSelected && !isCorrect)
                                      const Icon(
                                        CupertinoIcons.xmark_circle_fill,
                                        color: CupertinoAppColors.errorRed,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),

                        // Explanation
                        if (state.showAnswer) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: CupertinoAppSpacing.paddingAllLarge,
                            decoration: BoxDecoration(
                              color: CupertinoAppColors.warningOrange.withAlpha(
                                10,
                              ),
                              borderRadius:
                                  CupertinoAppSpacing.borderRadiusMedium,
                              border: Border.all(
                                color: CupertinoAppColors.warningOrange,
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  CupertinoIcons.lightbulb,
                                  color: CupertinoAppColors.warningOrange,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    question.explanation,
                                    style: CupertinoTheme.of(
                                      context,
                                    ).textTheme.textStyle,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  // Next Button
                  if (state.showAnswer)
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
                              context.read<QuizBloc>().add(NextQuestion());
                            },
                            child: Text(
                              progress < total
                                  ? 'अगला प्रश्न ▶'
                                  : 'परिणाम देखें',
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
}
