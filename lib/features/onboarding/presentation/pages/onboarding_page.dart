import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/di/injection.dart';
import '../blocs/onboarding_bloc.dart';
import '../blocs/onboarding_event.dart';
import '../blocs/onboarding_state.dart';
import '../widgets/onboarding_slide_1.dart';
import '../widgets/onboarding_slide_2.dart';
import '../widgets/onboarding_slide_3.dart';

/// Onboarding screen with 3 slides
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late PageController _pageController;
  late OnboardingBloc _onboardingBloc;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _onboardingBloc = OnboardingBloc();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _onboardingBloc.close();
    super.dispose();
  }

  void _onPageChanged(int index) {
    _onboardingBloc.add(OnboardingGoToSlide(index));
  }

  Future<void> _handleSkip() async {
    await _markOnboardingComplete();
    if (mounted) {
      context.go(AppRouter.languageSelection);
    }
  }

  Future<void> _handleNext() async {
    if (_onboardingBloc.state.isLastSlide) {
      await _markOnboardingComplete();
      if (mounted) {
        context.go(AppRouter.languageSelection);
      }
    } else {
      _onboardingBloc.add(const OnboardingNextSlide());
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _markOnboardingComplete() async {
    final prefs = getIt<SharedPreferences>();
    await prefs.setBool(AppConstants.keyOnboardingCompleted, true);
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isLightMode = brightness == Brightness.light;
    final colorScheme = CupertinoAppColors.getScheme(brightness);

    // Update status bar
    SystemChrome.setSystemUIOverlayStyle(
      AppTheme.getStatusBarStyle(brightness),
    );

    return BlocProvider.value(
      value: _onboardingBloc,
      child: BlocBuilder<OnboardingBloc, OnboardingState>(
        builder: (context, state) {
          return CupertinoPageScaffold(
            backgroundColor: isLightMode
                ? const Color(0xFFF5F5F5)
                : const Color(0xFF212121),
            child: SafeArea(
              child: Column(
                children: [
                  // Top bar with language selector and skip button
                  _buildTopBar(isLightMode, colorScheme),
                  
                  // Page content
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: _onPageChanged,
                      physics: const BouncingScrollPhysics(),
                      children: const [
                        OnboardingSlide1(),
                        OnboardingSlide2(),
                        OnboardingSlide3(),
                      ],
                    ),
                  ),

                  // Bottom navigation with indicators and next button
                  _buildBottomNavigation(
                    state,
                    isLightMode,
                    colorScheme,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopBar(bool isLightMode, CupertinoColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Language selector button
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              // Language selection can be added here
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: isLightMode
                    ? CupertinoColors.white
                    : const Color(0xFF2C2C2C).withOpacity(0.4),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isLightMode
                      ? const Color(0xFFE5E5EA)
                      : CupertinoColors.white.withOpacity(0.1),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    CupertinoIcons.globe,
                    size: 18,
                    color: CupertinoAppColors.tertiaryTeal,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'English',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isLightMode
                          ? const Color(0xFF4B5563)
                          : CupertinoColors.white.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    CupertinoIcons.chevron_down,
                    size: 16,
                    color: isLightMode
                        ? const Color(0xFF9CA3AF)
                        : CupertinoColors.white.withOpacity(0.6),
                  ),
                ],
              ),
            ),
          ),

          // Skip button
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: _handleSkip,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                'Skip',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isLightMode
                      ? const Color(0xFF6B7280)
                      : CupertinoColors.white.withOpacity(0.6),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation(
    OnboardingState state,
    bool isLightMode,
    CupertinoColorScheme colorScheme,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Page indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              state.totalSlides,
              (index) => _buildIndicator(
                index == state.currentSlideIndex,
                isLightMode,
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Next/Get Started button
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: _handleNext,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: CupertinoAppColors.tertiaryTeal,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoAppColors.tertiaryTeal.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.isLastSlide ? 'Get Started' : 'Next',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00363D),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      CupertinoIcons.arrow_right,
                      color: Color(0xFF00363D),
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicator(bool isActive, bool isLightMode) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 10,
      width: isActive ? 32 : 10,
      decoration: BoxDecoration(
        color: isActive
            ? CupertinoAppColors.secondaryPink
            : isLightMode
                ? const Color(0xFFDAE5E7)
                : CupertinoColors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(5),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: CupertinoAppColors.secondaryPink.withOpacity(0.4),
                  blurRadius: 10,
                  spreadRadius: 0,
                ),
              ]
            : null,
      ),
    );
  }
}

