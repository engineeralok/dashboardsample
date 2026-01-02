import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_typography.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';
import '../../../../core/utils/haptic_feedback_utils.dart';
import '../../../progress/presentation/blocs/progress_bloc.dart';
import '../../../progress/presentation/blocs/progress_event.dart';
import '../../../progress/presentation/blocs/progress_state.dart';
import '../blocs/home_bloc.dart';
import '../blocs/home_event.dart';
import '../blocs/home_state.dart';
import '../widgets/learning_path_widget.dart';
import '../widgets/feature_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<ProgressBloc>()
            ..add(UpdateStreak())
            ..add(LoadProgress()),
        ),
        BlocProvider(
          create: (context) => getIt<HomeBloc>()..add(const LoadHomeData()),
        ),
      ],
      child: const HomePageContent(),
    );
  }
}

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);

    return CupertinoPageScaffold(
      backgroundColor: colorScheme.scaffoldBackground,
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          AppConstants.appName,
          style: CupertinoTheme.of(context).textTheme.navTitleTextStyle?.copyWith(
                color: CupertinoAppColors.primaryPurple,
                fontWeight: FontWeight.bold,
              ),
        ),
        backgroundColor: AppTheme.getNavigationBarBackground(brightness),
        border: AppTheme.getNavigationBarBorder(brightness),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: () {
            HapticFeedbackUtils.lightImpact();
            context.read<HomeBloc>().add(const RefreshHomeData());
            context.read<ProgressBloc>().add(LoadProgress());
          },
          child: const Icon(
            CupertinoIcons.refresh,
            color: CupertinoAppColors.linkBlue,
          ),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: SafeArea(
              child: BlocBuilder<HomeBloc, HomeState>(
                builder: (context, homeState) {
                  return CustomScrollView(
                    slivers: [
                      // Progress Stats Card
                SliverToBoxAdapter(
                  child: BlocBuilder<ProgressBloc, ProgressState>(
                    builder: (context, progressState) {
                      if (progressState is ProgressLoaded) {
                        return Container(
                          margin: CupertinoAppSpacing.marginHorizontalLarge.copyWith(
                            top: CupertinoAppSpacing.sm,
                            bottom: CupertinoAppSpacing.sm,
                          ),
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
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatItem(
                                context,
                                '🔥',
                                '${progressState.progress.currentStreak}',
                                'दिन स्ट्रीक',
                              ),
                              _buildStatItem(
                                context,
                                '📚',
                                '${progressState.progress.completedLessons.length}',
                                'पाठ पूरे',
                              ),
                              _buildStatItem(
                                context,
                                '⭐',
                                '${progressState.progress.totalScore}',
                                'कुल स्कोर',
                              ),
                            ],
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),

                // Learning Path Section
                if (homeState is HomeLoaded) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: CupertinoAppSpacing.paddingVertical,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: CupertinoAppSpacing.paddingHorizontalLarge,
                            child: Text(
                              'अपना सीखने का रास्ता',
                              style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                            ),
                          ),
                          const SizedBox(height: 16),
                          LearningPathWidget(
                            lessons: homeState.allLessons,
                            progress: homeState.progress,
                            unlockedLevels: homeState.unlockedLevels,
                            levelProgress: homeState.levelProgress,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                // Quick Access Section
                SliverToBoxAdapter(
                  child: Padding(
                    padding: CupertinoAppSpacing.paddingVertical,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: CupertinoAppSpacing.paddingHorizontalLarge,
                          child: Text(
                            'त्वरित पहुंच',
                            style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                // Features Grid
                SliverPadding(
                  padding: CupertinoAppSpacing.paddingHorizontalLarge,
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.1,
                    ),
                    delegate: SliverChildListDelegate([
                      FeatureCard(
                        icon: '🎴',
                        title: AppConstants.flashcardsHindi,
                        subtitle: 'अभ्यास करें',
                        onTap: () {
                          if (homeState is HomeLoaded) {
                            final unlockedLevels = homeState.unlockedLevels;
                            final level = unlockedLevels.isNotEmpty
                                ? unlockedLevels.first
                                : AppConstants.levelBeginner;
                            context.push(
                              '/flashcards?level=$level&category=hiragana',
                            );
                          }
                        },
                      ),
                      FeatureCard(
                        icon: '❓',
                        title: AppConstants.quizHindi,
                        subtitle: 'परीक्षा',
                        onTap: () {
                          if (homeState is HomeLoaded) {
                            final unlockedLevels = homeState.unlockedLevels;
                            final level = unlockedLevels.isNotEmpty
                                ? unlockedLevels.first
                                : AppConstants.levelBeginner;
                            context.push(
                              '/quiz?level=$level&category=hiragana',
                            );
                          }
                        },
                      ),
                    ]),
                  ),
                ),

                      const SliverToBoxAdapter(
                        child: SizedBox(height: 80), // Space for bottom nav
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const BottomNavBar(currentItem: NavItem.home),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String emoji,
    String value,
    String label,
  ) {
    return Column(
      children: [
        Text(
          emoji,
          style: const TextStyle(fontSize: 32),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: CupertinoTheme.of(context).textTheme.navTitleTextStyle?.copyWith(
                color: CupertinoColors.white,
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle?.copyWith(
                color: CupertinoColors.white.withOpacity(0.7),
              ),
        ),
      ],
    );
  }
}
