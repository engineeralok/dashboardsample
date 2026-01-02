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
import '../blocs/flashcard_bloc.dart';
import '../blocs/flashcard_event.dart';
import '../blocs/flashcard_state.dart';
import '../widgets/flashcard_widget.dart';

class FlashcardsPage extends StatelessWidget {
  final String level;
  final String category;

  const FlashcardsPage({
    super.key,
    required this.level,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<FlashcardBloc>()..add(LoadFlashcardSet(level, category)),
      child: const FlashcardsPageContent(),
    );
  }
}

class FlashcardsPageContent extends StatelessWidget {
  const FlashcardsPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('फ्लैशकार्ड'),
        leading: CupertinoNavigationBarBackButton(
          onPressed: () => context.pop(),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: () {
            HapticFeedbackUtils.lightImpact();
            context.read<FlashcardBloc>().add(ShuffleFlashcards());
          },
          child: const Icon(
            CupertinoIcons.shuffle,
            color: CupertinoAppColors.linkBlue,
          ),
        ),
        backgroundColor: AppTheme.getNavigationBarBackground(brightness),
        border: AppTheme.getNavigationBarBorder(brightness),
      ),
      child: SafeArea(
        child: BlocBuilder<FlashcardBloc, FlashcardState>(
          builder: (context, state) {
            if (state is FlashcardLoading) {
              return const Center(
                child: CupertinoActivityIndicator(
                  radius: AppDimensions.activityIndicatorRadius,
                ),
              );
            }

            if (state is FlashcardError) {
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
                      'फ्लैशकार्ड लोड नहीं हो सके',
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

            if (state is FlashcardLoaded) {
              final currentCard =
                  state.flashcardSet.cards[state.currentIndex];
              final progress = state.currentIndex + 1;
              final total = state.flashcardSet.cards.length;
              final colorScheme = CupertinoAppColors.getScheme(brightness);

              return Column(
                children: [
                  // Progress Bar
                  Container(
                    padding: CupertinoAppSpacing.paddingHorizontalLarge.copyWith(
                      top: CupertinoAppSpacing.md,
                      bottom: CupertinoAppSpacing.md,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              state.flashcardSet.title,
                              style: CupertinoTheme.of(context).textTheme.actionTextStyle,
                            ),
                            Text(
                              '$progress / $total',
                              style: CupertinoTheme.of(context)
                                  .textTheme
                                  .textStyle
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
                              borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                            ),
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: progress / total,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: CupertinoAppColors.primaryPurple,
                                  borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Flashcard
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: CupertinoAppSpacing.paddingAllLarge,
                        child: FlashcardWidget(
                          card: currentCard,
                          isFlipped: state.isFlipped,
                          onTap: () {
                            HapticFeedbackUtils.lightImpact();
                            context.read<FlashcardBloc>().add(FlipFlashcard());
                          },
                        ),
                      ),
                    ),
                  ),

                  // Navigation Buttons
                  Container(
                    padding: CupertinoAppSpacing.paddingAllLarge,
                    decoration: BoxDecoration(
                      color: colorScheme.secondarySystemBackground,
                      boxShadow: CupertinoAppShadows.navigationShadow,
                    ),
                    child: SafeArea(
                      top: false,
                      child: Row(
                        children: [
                          Expanded(
                            child: CupertinoButton(
                              color: state.currentIndex > 0
                                  ? CupertinoAppColors.tertiaryTeal
                                  : CupertinoAppColors.inactiveGray.withOpacity(0.5),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                              onPressed: state.currentIndex > 0
                                  ? () {
                                      HapticFeedbackUtils.buttonTap();
                                      context
                                          .read<FlashcardBloc>()
                                          .add(PreviousFlashcard());
                                    }
                                  : null,
                              child: const Text(
                                '◀ पिछला',
                                style: TextStyle(color: CupertinoColors.white),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: CupertinoButton(
                              color: AppTheme.primaryButtonColor,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              borderRadius: CupertinoAppSpacing.borderRadiusSmall,
                              onPressed: () {
                                HapticFeedbackUtils.buttonTap();
                                context
                                    .read<FlashcardBloc>()
                                    .add(NextFlashcard());
                              },
                              child: const Text(
                                'अगला ▶',
                                style: TextStyle(color: CupertinoColors.white),
                              ),
                            ),
                          ),
                        ],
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

