import 'dart:math' as math;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/cupertino_colors.dart';

/// Third onboarding slide: Start Your Journey
class OnboardingSlide3 extends StatefulWidget {
  const OnboardingSlide3({super.key});

  @override
  State<OnboardingSlide3> createState() => _OnboardingSlide3State();
}

class _OnboardingSlide3State extends State<OnboardingSlide3>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isLightMode = brightness == Brightness.light;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),

            // Illustration with rotating rings - wrapped to allow overflow
            SizedBox(
              width: 400, // Allow background blurs to extend beyond 320
              height: 400,
              child: _buildIllustration(isLightMode),
            ),

            const SizedBox(height: 40),

            // Title
            Text(
              'Start Your',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: isLightMode
                    ? const Color(0xFF101818)
                    : CupertinoColors.white,
                height: 1.2,
                letterSpacing: -0.5,
              ),
              textAlign: TextAlign.center,
            ),
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [
                  CupertinoAppColors.tertiaryTeal,
                  CupertinoAppColors.primaryPurple,
                ],
              ).createShader(bounds),
              child: Text(
                'Journey',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                  height: 1.2,
                  letterSpacing: -0.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 16),

            // Description
            Text(
              'Learn Hiragana, Katakana, and Kanji with customized lessons available in Hindi, English, and Hinglish.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: isLightMode
                    ? const Color(0xFF4B5563)
                    : const Color(0xFFA0AEC0),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration(bool isLightMode) {
    return SizedBox(
      width: 320,
      height: 320,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none, // Allow background blurs to overflow
        children: [
          // Background gradient blurs
          Positioned(
            top: -20,
            left: -60,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: CupertinoAppColors.primaryPurple.withOpacity(0.2),
              ),
            ),
          ),
          Positioned(
            bottom: -40,
            right: -60,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: CupertinoAppColors.tertiaryTeal.withOpacity(0.1),
              ),
            ),
          ),

          // Rotating decorative rings
          AnimatedBuilder(
            animation: _rotationController,
            builder: (context, child) {
              return Transform.rotate(
                angle: _rotationController.value * 2 * math.pi,
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: CupertinoColors.white.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: _rotationController,
            builder: (context, child) {
              return Transform.rotate(
                angle: -_rotationController.value * 2 * math.pi * 1.5,
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: CupertinoAppColors.tertiaryTeal.withOpacity(0.3),
                      width: 1,
                      style: BorderStyle.solid,
                    ),
                  ),
                ),
              );
            },
          ),

          // Main image container
          Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isLightMode
                  ? const Color(0xFFF5F5F5)
                  : const Color(
                      0xFF212121,
                    ), // Background color to prevent rectangle showing
              boxShadow: [
                BoxShadow(
                  color: CupertinoAppColors.tertiaryTeal.withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/splash_screen_last_slide.png',
                fit: BoxFit.cover,
                width: 280,
                height: 280,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: isLightMode
                        ? const Color(0xFFF5F5F5)
                        : const Color(0xFF212121),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
