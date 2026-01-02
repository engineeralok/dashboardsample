import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';
import '../core/routes/app_router.dart';
import '../core/theme/cupertino_colors.dart';
import '../core/theme/cupertino_typography.dart';
import '../core/utils/haptic_feedback_utils.dart';
import '../core/di/injection.dart';

/// Language selection screen where users choose their native language
/// to learn Japanese with Minako Dash
class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String? _selectedLanguage;

  @override
  void initState() {
    super.initState();
    _loadSelectedLanguage();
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

  Future<void> _loadSelectedLanguage() async {
    final prefs = getIt<SharedPreferences>();
    final savedLanguage = prefs.getString(AppConstants.keySelectedLanguage);
    if (savedLanguage != null && mounted) {
      setState(() {
        _selectedLanguage = savedLanguage;
      });
    } else {
      // Default to Hindi if nothing is selected
      setState(() {
        _selectedLanguage = AppConstants.languageHindi;
      });
    }
  }

  Future<void> _saveLanguageAndContinue() async {
    if (_selectedLanguage == null) return;

    HapticFeedbackUtils.heavyImpact();

    final prefs = getIt<SharedPreferences>();
    await prefs.setString(AppConstants.keySelectedLanguage, _selectedLanguage!);

    if (mounted) {
      // Navigate to home page
      context.go(AppRouter.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isLightMode = brightness == Brightness.light;

    // Update status bar based on brightness
    _updateStatusBar(brightness);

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
          _buildGradientMesh(isLightMode),

          // Decorative Japanese characters
          _buildDecorativeCharacters(isLightMode),

          // Main content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  // Header section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back button
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        minSize: 0,
                        onPressed: () {
                          HapticFeedbackUtils.lightImpact();
                          context.pop();
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color:
                                  (isLightMode
                                          ? CupertinoColors.black
                                          : CupertinoColors.white)
                                      .withAlpha(25),
                              width: 1,
                            ),
                          ),
                          child: Icon(
                            CupertinoIcons.arrow_left,
                            size: 20,
                            color: isLightMode
                                ? CupertinoColors.black
                                : CupertinoColors.white,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Title
                      Text(
                        'Language Selection',
                        style: CupertinoTheme.of(context)
                            .textTheme
                            .navLargeTitleTextStyle
                            .copyWith(
                              color: isLightMode
                                  ? CupertinoColors.black
                                  : CupertinoColors.white,
                              fontWeight: FontWeight.w800,
                            ),
                      ),

                      const SizedBox(height: 8),

                      // Description
                      Text(
                        'Choose your preferred language to start learning Japanese with Minako Dash.',
                        style: CupertinoTheme.of(context).textTheme.textStyle
                            .copyWith(
                              color:
                                  (isLightMode
                                          ? CupertinoColors.black
                                          : CupertinoColors.white)
                                      .withAlpha(180),
                              fontSize: 16,
                              height: 1.5,
                            ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Language options
                  Expanded(
                    child: ListView(
                      children: [
                        _buildLanguageOption(
                          value: AppConstants.languageHindi,
                          icon: 'अ',
                          title: 'Hindi',
                          subtitle: 'हिंदी और Hinglish में सीखें',
                          accentColor: const Color(
                            AppConstants.splashAccentPink,
                          ),
                          isLightMode: isLightMode,
                        ),
                        const SizedBox(height: 16),
                        _buildLanguageOption(
                          value: AppConstants.languageEnglish,
                          icon: 'En',
                          title: 'English',
                          subtitle: 'International',
                          accentColor: const Color(
                            AppConstants.splashAccentTeal,
                          ),
                          isLightMode: isLightMode,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Continue button
                  Padding(
                    padding: const EdgeInsets.only(bottom: 32),
                    child: SizedBox(
                      width: double.infinity,
                      child: CupertinoButton(
                        padding: EdgeInsets.zero,
                        onPressed: _selectedLanguage != null
                            ? _saveLanguageAndContinue
                            : null,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                CupertinoAppColors.primaryPurple,
                                Color(AppConstants.splashAccentPink),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  AppConstants.splashAccentPink,
                                ).withAlpha(64),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Continue',
                                style:
                                    CupertinoAppTypography.headlineLight(
                                      CupertinoColors.white,
                                    ).copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                CupertinoIcons.arrow_right,
                                color: CupertinoColors.white,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientMesh(bool isLightMode) {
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
                    isLightMode ? 30 : 77,
                  ),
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
                  ).withAlpha(isLightMode ? 20 : 51),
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
                  ).withAlpha(isLightMode ? 20 : 51),
                ),
              ),
            ),
            // Blur overlay for the entire mesh
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Container(color: Colors.transparent),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDecorativeCharacters(bool isLightMode) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            // 言葉 (top right)
            Positioned(
              top: 40,
              right: 0,
              child: Opacity(
                opacity: 0.05,
                child: Text(
                  '言葉',
                  style: TextStyle(
                    fontSize: 144,
                    fontWeight: FontWeight.bold,
                    color: isLightMode
                        ? CupertinoColors.black
                        : CupertinoColors.white,
                  ),
                ),
              ),
            ),
            // 学ぶ (bottom left)
            Positioned(
              bottom: 80,
              left: 0,
              child: Opacity(
                opacity: 0.05,
                child: Text(
                  '学ぶ',
                  style: TextStyle(
                    fontSize: 96,
                    fontWeight: FontWeight.bold,
                    color: isLightMode
                        ? CupertinoColors.black
                        : CupertinoColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption({
    required String value,
    required String icon,
    required String title,
    required String subtitle,
    required Color accentColor,
    required bool isLightMode,
  }) {
    final isSelected = _selectedLanguage == value;
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);

    return GestureDetector(
      onTap: () {
        HapticFeedbackUtils.selectionClick();
        setState(() {
          _selectedLanguage = value;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? accentColor
                : (isLightMode ? CupertinoColors.black : CupertinoColors.white)
                      .withAlpha(25),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon circle
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accentColor.withAlpha(25),
              ),
              child: Center(
                child: Text(
                  icon,
                  style: TextStyle(
                    fontSize: icon.length == 1 ? 24 : 18,
                    fontWeight: FontWeight.bold,
                    color: accentColor,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 16),

            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: CupertinoTheme.of(context).textTheme.actionTextStyle
                        .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: CupertinoTheme.of(context).textTheme.textStyle
                        .copyWith(
                          fontSize: 14,
                          color: colorScheme.secondaryText,
                        ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 16),

            // Radio button indicator
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? accentColor : Colors.transparent,
                border: Border.all(
                  color: isSelected ? accentColor : colorScheme.divider,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      CupertinoIcons.check_mark,
                      size: 14,
                      color: CupertinoColors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
