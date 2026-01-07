import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';
import '../blocs/progress_bloc.dart';
import '../blocs/progress_event.dart';
import '../blocs/progress_state.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProgressBloc>()..add(LoadProgress()),
      child: const ProgressPageContent(),
    );
  }
}

class ProgressPageContent extends StatelessWidget {
  const ProgressPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('आपकी प्रगति'),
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
              child: BlocBuilder<ProgressBloc, ProgressState>(
                builder: (context, state) {
                  if (state is ProgressLoading) {
                    return const Center(
                      child: CupertinoActivityIndicator(
                        radius: AppDimensions.activityIndicatorRadius,
                      ),
                    );
                  }

                  if (state is ProgressError) {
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
                            'प्रगति लोड नहीं हो सकी',
                            style: CupertinoTheme.of(
                              context,
                            ).textTheme.navTitleTextStyle,
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is ProgressLoaded) {
                    final progress = state.progress;
                    final colorScheme = CupertinoAppColors.getScheme(
                      brightness,
                    );

                    return ListView(
                      padding: CupertinoAppSpacing.paddingAllLarge,
                      children: [
                        // Streak Card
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
                          child: Column(
                            children: [
                              const Text('🔥', style: TextStyle(fontSize: 64)),
                              const SizedBox(height: 16),
                              Text(
                                '${progress.currentStreak} दिन',
                                style: const TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: CupertinoColors.white,
                                ),
                              ),
                              Text(
                                'सीखने की स्ट्रीक',
                                style: CupertinoTheme.of(context)
                                    .textTheme
                                    .actionTextStyle
                                    .copyWith(
                                      color: CupertinoColors.white.withAlpha(
                                        70,
                                      ),
                                    ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Stats Grid
                        Row(
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                context,
                                '📚',
                                '${progress.completedLessons.length}',
                                'पूरे किए गए\nपाठ',
                                colorScheme,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildStatCard(
                                context,
                                '⭐',
                                '${progress.totalScore}',
                                'कुल\nस्कोर',
                                colorScheme,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                context,
                                '❓',
                                '${progress.quizScores.length}',
                                'पूरे किए गए\nक्विज़',
                                colorScheme,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildStatCard(
                                context,
                                '📊',
                                progress.quizScores.isEmpty
                                    ? '0%'
                                    : '${_calculateAverageScore(progress.quizScores)}%',
                                'औसत\nस्कोर',
                                colorScheme,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Completed Lessons
                        if (progress.completedLessons.isNotEmpty) ...[
                          Text(
                            'पूरे किए गए पाठ',
                            style: CupertinoTheme.of(
                              context,
                            ).textTheme.navTitleTextStyle,
                          ),
                          const SizedBox(height: 12),
                          ...progress.completedLessons.map((lessonId) {
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: CupertinoAppSpacing.paddingAll,
                              decoration: BoxDecoration(
                                color: colorScheme.cardBackground,
                                borderRadius:
                                    CupertinoAppSpacing.borderRadiusMedium,
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    CupertinoIcons.check_mark_circled_solid,
                                    color: CupertinoAppColors.successGreen,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      lessonId
                                          .replaceAll('_', ' ')
                                          .toUpperCase(),
                                      style: CupertinoTheme.of(
                                        context,
                                      ).textTheme.textStyle,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],

                        // Quiz Scores
                        if (progress.quizScores.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          Text(
                            'क्विज़ स्कोर',
                            style: CupertinoTheme.of(
                              context,
                            ).textTheme.navTitleTextStyle,
                          ),
                          const SizedBox(height: 12),
                          ...progress.quizScores.entries.map((entry) {
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: CupertinoAppSpacing.paddingAll,
                              decoration: BoxDecoration(
                                color: colorScheme.cardBackground,
                                borderRadius:
                                    CupertinoAppSpacing.borderRadiusMedium,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: CupertinoAppColors.primaryPurple,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${entry.value}',
                                        style: const TextStyle(
                                          color: CupertinoColors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      entry.key
                                          .replaceAll('_', ' ')
                                          .toUpperCase(),
                                      style: CupertinoTheme.of(
                                        context,
                                      ).textTheme.textStyle,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],

                        if (progress.completedLessons.isEmpty &&
                            progress.quizScores.isEmpty) ...[
                          const SizedBox(height: 48),
                          Center(
                            child: Column(
                              children: [
                                const Icon(
                                  CupertinoIcons.book,
                                  size: 64,
                                  color: CupertinoAppColors.textSecondary,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'अभी तक कोई प्रगति नहीं',
                                  style: CupertinoTheme.of(
                                    context,
                                  ).textTheme.actionTextStyle,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'सीखना शुरू करें!',
                                  style: CupertinoTheme.of(
                                    context,
                                  ).textTheme.textStyle,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
          const BottomNavBar(currentItem: NavItem.progress),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String emoji,
    String value,
    String label,
    CupertinoColorScheme colorScheme,
  ) {
    return Container(
      padding: CupertinoAppSpacing.paddingAllLarge,
      decoration: BoxDecoration(
        color: colorScheme.cardBackground,
        borderRadius: CupertinoAppSpacing.borderRadiusMedium,
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 32)),
          const SizedBox(height: 12),
          Text(
            value,
            style: CupertinoTheme.of(
              context,
            ).textTheme.navTitleTextStyle.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  int _calculateAverageScore(Map<String, int> scores) {
    if (scores.isEmpty) return 0;
    final total = scores.values.reduce((a, b) => a + b);
    return (total / scores.length).round();
  }
}
