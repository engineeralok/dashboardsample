import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';
import '../core/routes/app_router.dart';
import '../core/theme/cupertino_colors.dart';
import '../core/di/injection.dart';
import '../widgets/splash_mascot_widget.dart';
import '../widgets/animated_progress_bar.dart';

/// Splash screen with animated mascot, title, tagline, and progress bar
/// Auto-navigates to home after 3.5 seconds
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _contentController;
  late AnimationController _progressController;
  late AnimationController _floatController;
  late AnimationController _pulseController;

  late Animation<double> _mascotOpacity;
  late Animation<double> _mascotScale;
  late Animation<Offset> _titleOffset;
  late Animation<double> _titleOpacity;
  late Animation<double> _taglineOpacity;
  late Animation<double> _floatAnimation;
  late Animation<double> _pulseAnimation1;
  late Animation<double> _pulseAnimation2;
  late Animation<double> _pulseAnimation3;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startAnimations();
    _navigateNext();
  }

  void _updateStatusBar(Brightness brightness) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: brightness == Brightness.light
            ? Brightness.dark
            : Brightness.light,
        statusBarBrightness: brightness == Brightness.light
            ? Brightness.light
            : Brightness.dark,
      ),
    );
  }

  void _setupAnimations() {
    // Content animation controller (for mascot, title, tagline)
    _contentController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    // Progress animation controller (starts later)
    _progressController = AnimationController(
      duration: AppConstants.splashProgressDuration,
      vsync: this,
    );

    // Floating animation for mascot
    _floatController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    // Pulse animation for decorative characters
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Mascot animations (0ms delay, 800ms duration)
    _mascotOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _contentController,
        curve: const Interval(0.0, 0.67, curve: Curves.easeIn),
      ),
    );

    _mascotScale = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _contentController,
        curve: const Interval(0.0, 0.67, curve: Curves.easeIn),
      ),
    );

    // Title animations (200ms delay, 800ms duration)
    _titleOffset = Tween<Offset>(begin: const Offset(0, 30), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _contentController,
            curve: const Interval(0.17, 0.83, curve: Curves.easeOut),
          ),
        );

    _titleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _contentController,
        curve: const Interval(0.17, 0.83, curve: Curves.easeOut),
      ),
    );

    // Tagline animation (600ms delay, 600ms duration)
    _taglineOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _contentController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );

    // Floating animation
    _floatAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    // Pulse animations for decorative characters (with delays)
    _pulseAnimation1 = Tween<double>(begin: 0.35, end: 0.25).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseAnimation2 = Tween<double>(begin: 0.35, end: 0.25).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseAnimation3 = Tween<double>(begin: 0.2, end: 0.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  void _startAnimations() {
    // Start content animations immediately
    _contentController.forward();

    // Start floating animation (looping)
    _floatController.repeat(reverse: true);

    // Start pulse animations (looping)
    _pulseController.repeat(reverse: true);

    // Start progress bar animation after 800ms
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        _progressController.repeat();
      }
    });
  }

  Future<void> _navigateNext() async {
    await Future.delayed(AppConstants.splashDuration);
    if (!mounted) return;

    final prefs = getIt<SharedPreferences>();

    // Check if onboarding is completed
    final onboardingCompleted =
        prefs.getBool(AppConstants.keyOnboardingCompleted) ?? false;

    if (!onboardingCompleted) {
      // Navigate to onboarding if not completed
      context.go(AppRouter.onboarding);
      return;
    }

    // Check if language is already selected
    final selectedLanguage = prefs.getString(AppConstants.keySelectedLanguage);

    if (selectedLanguage == null) {
      // Navigate to language selection if not selected
      context.go(AppRouter.languageSelection);
    } else {
      // Navigate to home if language is already selected
      context.go(AppRouter.home);
    }
  }

  @override
  void dispose() {
    _contentController.dispose();
    _progressController.dispose();
    _floatController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Respect accessibility settings
    final disableAnimations = MediaQuery.of(context).disableAnimations;
    final brightness = CupertinoTheme.brightnessOf(context);

    // Update status bar based on brightness
    _updateStatusBar(brightness);

    final isLightMode = brightness == Brightness.light;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isLightMode
              ? [
                  const Color(AppConstants.splashBackgroundLightTop),
                  const Color(AppConstants.splashBackgroundLightBottom),
                ]
              : [
                  const Color(AppConstants.splashBackgroundDark),
                  const Color(AppConstants.splashBackgroundLight),
                ],
        ),
      ),
      child: Stack(
        children: [
          // Gradient mesh background
          _buildGradientMesh(disableAnimations, isLightMode),

          // Decorative Japanese characters
          _buildDecorativeCharacters(disableAnimations, isLightMode),

          // Main content
          SafeArea(
            child: Column(
              children: [
                // Top spacer
                const Spacer(flex: 2),

                // Main content area
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Mascot with glow effect
                    if (disableAnimations)
                      _buildMascotWithGlow(AlwaysStoppedAnimation(0.0))
                    else
                      AnimatedBuilder(
                        animation: _floatAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(
                              0,
                              -15 *
                                  (0.5 -
                                      (0.5 - _floatAnimation.value).abs() * 2),
                            ),
                            child: _buildMascotWithGlow(_mascotOpacity),
                          );
                        },
                      ),

                    const SizedBox(height: 32),

                    // App Name with gradient
                    if (disableAnimations)
                      _buildAppName(1.0, Offset.zero, isLightMode)
                    else
                      SlideTransition(
                        position: _titleOffset,
                        child: FadeTransition(
                          opacity: _titleOpacity,
                          child: _buildAppName(1.0, Offset.zero, isLightMode),
                        ),
                      ),

                    const SizedBox(height: 12),

                    // Divider line
                    Container(
                      height: 1,
                      width: 96,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            (isLightMode
                                    ? CupertinoColors.black
                                    : CupertinoColors.white)
                                .withAlpha(30),
                            Colors.transparent,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(0.5),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Tagline
                    if (disableAnimations)
                      _buildTagline(1.0, isLightMode)
                    else
                      FadeTransition(
                        opacity: _taglineOpacity,
                        child: _buildTagline(1.0, isLightMode),
                      ),
                  ],
                ),

                // Bottom spacer
                const Spacer(flex: 2),

                // Bottom loading section
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 40,
                  ),
                  child: Column(
                    children: [
                      // Loading text and version
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Loading',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 2,
                                color: CupertinoAppColors.primaryPurple,
                              ),
                            ),
                            Text(
                              'v${AppConstants.appVersion}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color:
                                    (isLightMode
                                            ? CupertinoColors.black
                                            : CupertinoColors.white)
                                        .withAlpha(70),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Progress bar with shimmer
                      SizedBox(
                        width: double.infinity,
                        child: disableAnimations
                            ? _buildStaticProgressBar(isLightMode)
                            : AnimatedProgressBar(isLightMode: isLightMode),
                      ),

                      const SizedBox(height: 16),

                      // Call to action text
                      SizedBox(
                        width: 200,
                        child: Text(
                          'Start your journey to N5 proficiency today',
                          style: TextStyle(
                            fontSize: 10,
                            color:
                                (isLightMode
                                        ? CupertinoColors.black
                                        : CupertinoColors.white)
                                    .withAlpha(60),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientMesh(bool disableAnimations, bool isLightMode) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            // Purple blob (top left)
            Positioned(
              top: -100,
              left: -100,
              child: Container(
                width: 500,
                height: 500,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: CupertinoAppColors.primaryPurple.withAlpha(
                    isLightMode ? 15 : 30,
                  ),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),
            // Teal blob (bottom right)
            Positioned(
              bottom: -100,
              right: -100,
              child: Container(
                width: 500,
                height: 500,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(
                    AppConstants.splashAccentTeal,
                  ).withAlpha(isLightMode ? 10 : 20),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),
            // Pink blob (center)
            Positioned(
              top: MediaQuery.of(context).size.height * 0.4,
              left: MediaQuery.of(context).size.width * 0.5 - 200,
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(
                    AppConstants.splashAccentPink,
                  ).withAlpha(isLightMode ? 10 : 20),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDecorativeCharacters(bool disableAnimations, bool isLightMode) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            // あ (top left)
            Positioned(
              top: 80,
              left: 40,
              child: AnimatedBuilder(
                animation: disableAnimations
                    ? AlwaysStoppedAnimation(0.35)
                    : _pulseAnimation1,
                builder: (context, child) {
                  return Opacity(
                    opacity: disableAnimations ? 0.35 : _pulseAnimation1.value,
                    child: Text(
                      'あ',
                      style: TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.bold,
                        color: isLightMode
                            ? CupertinoAppColors.primaryPurple.withAlpha(180)
                            : CupertinoAppColors.primaryPurple,
                      ),
                    ),
                  );
                },
              ),
            ),
            // ん (bottom right)
            Positioned(
              bottom: 160,
              right: 40,
              child: AnimatedBuilder(
                animation: disableAnimations
                    ? AlwaysStoppedAnimation(0.35)
                    : _pulseAnimation2,
                builder: (context, child) {
                  return Opacity(
                    opacity: disableAnimations ? 0.35 : _pulseAnimation2.value,
                    child: Text(
                      'ん',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: isLightMode
                            ? const Color(
                                AppConstants.splashAccentPink,
                              ).withAlpha(180)
                            : const Color(AppConstants.splashAccentPink),
                      ),
                    ),
                  );
                },
              ),
            ),
            // 学 (top right)
            Positioned(
              top: MediaQuery.of(context).size.height * 0.33,
              right: 48,
              child: AnimatedBuilder(
                animation: disableAnimations
                    ? AlwaysStoppedAnimation(0.5)
                    : _pulseAnimation3,
                builder: (context, child) {
                  return Opacity(
                    opacity: disableAnimations ? 0.5 : _pulseAnimation3.value,
                    child: Text(
                      '学',
                      style: TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.bold,
                        color: isLightMode
                            ? const Color(
                                AppConstants.splashAccentTeal,
                              ).withAlpha(180)
                            : const Color(AppConstants.splashAccentTeal),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMascotWithGlow(Animation<double> opacity) {
    return AnimatedBuilder(
      animation: opacity,
      builder: (context, child) {
        return Opacity(
          opacity: opacity.value,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              // Glowing effect behind mascot
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(
                        AppConstants.splashAccentPink,
                      ).withOpacity(0.4),
                      CupertinoAppColors.primaryPurple.withOpacity(0.4),
                      const Color(
                        AppConstants.splashAccentTeal,
                      ).withOpacity(0.4),
                    ],
                  ),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                  child: Container(color: Colors.transparent),
                ),
              ),
              // Mascot
              SplashMascotWidget(opacity: opacity, scale: _mascotScale),
              // Floating badge
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(
                      0xFF1A0F2E,
                    ), // Dark plum/indigo background
                    borderRadius: BorderRadius.circular(20), // Pill-shaped
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        CupertinoIcons.globe,
                        size: 18,
                        color: const Color(AppConstants.splashAccentPink),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'JP',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: CupertinoColors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStaticProgressBar(bool isLightMode) {
    return Container(
      height: 8,
      decoration: BoxDecoration(
        color: (isLightMode ? CupertinoColors.black : CupertinoColors.white)
            .withAlpha(10),
        borderRadius: BorderRadius.circular(4),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: FractionallySizedBox(
          widthFactor: 1.0,
          alignment: Alignment.centerLeft,
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(AppConstants.splashAccentPink),
                  CupertinoAppColors.primaryPurple,
                  Color(AppConstants.splashAccentTeal),
                ],
              ),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppName(double opacity, Offset offset, bool isLightMode) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          CupertinoAppColors.primaryPurple,
          Color(AppConstants.splashAccentPink),
          Color(AppConstants.splashAccentTeal),
        ],
      ).createShader(bounds),
      child: Text(
        AppConstants.appName,
        style: TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.w800,
          color: isLightMode ? Colors.black : Colors.white,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  Widget _buildTagline(double opacity, bool isLightMode) {
    return Opacity(
      opacity: opacity,
      child: Text(
        'Learn Japanese',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: (isLightMode ? CupertinoColors.black : CupertinoColors.white)
              .withAlpha(80),
        ),
      ),
    );
  }
}
