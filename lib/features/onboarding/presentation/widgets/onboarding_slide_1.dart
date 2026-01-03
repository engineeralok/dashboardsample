import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/cupertino_colors.dart';

/// First onboarding slide: Welcome to Japanese Learning
class OnboardingSlide1 extends StatelessWidget {
  const OnboardingSlide1({super.key});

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

            // Illustration container - wrapped to allow badge overflow
            SizedBox(
              width: 400, // Allow badges to extend beyond 320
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
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Japanese',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: CupertinoAppColors.secondaryPink,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),
                  TextSpan(
                    text: ' ',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isLightMode
                          ? const Color(0xFF101818)
                          : CupertinoColors.white,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),
                  TextSpan(
                    text: 'Journey',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: CupertinoAppColors.tertiaryTeal,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Description
            Text(
              'Embark on an exciting journey to master Japanese. Learn at your own pace with interactive lessons, flashcards, and quizzes designed for all levels.',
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
    return AspectRatio(
      aspectRatio: 1.0,
      child: SizedBox(
        width: 320,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none, // Allow badges to overflow
          children: [
            // Background gradient blur (90% width/height, centered)
            Positioned(
              top:
                  16, // 10% of 320 = 32, but we want 90% so 5% on each side = 16
              left: 16,
              right: 16,
              bottom: 16,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: Alignment.topLeft,
                    colors: [
                      CupertinoAppColors.tertiaryTeal.withOpacity(0.2),
                      CupertinoAppColors.secondaryPink.withOpacity(0.2),
                    ],
                  ),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),

            // Main image container (full width/height)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/splash_screen_first_slide.png',
                    ),
                    fit: BoxFit.contain,
                    alignment: Alignment.center,
                  ),
                ),
              ),
            ),

            // Step 1 badge (positioned at -bottom-4 -right-2, w-24, rotate-3)
            Positioned(
              bottom: -16,
              right: -8,
              child: Transform.rotate(
                angle: 0.052, // ~3 degrees in radians
                child: Container(
                  width: 96, // w-24 = 96px
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isLightMode
                        ? CupertinoColors.white
                        : const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: isLightMode
                          ? const Color(0xFFF3F4F6)
                          : const Color(0xFF424242),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Character with underline SVG
                      SizedBox(
                        height: 60,
                        width: 60,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Text(
                              'あ',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: isLightMode
                                    ? const Color(0xFF212121)
                                    : CupertinoColors.white,
                                fontFamily: 'serif',
                              ),
                            ),
                            // Decorative underline (matching SVG)
                            Positioned(
                              bottom: 4,
                              child: CustomPaint(
                                size: const Size(60, 20),
                                painter: _UnderlinePainter(
                                  color: CupertinoAppColors.secondaryPink
                                      .withOpacity(0.8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'STEP 1',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: CupertinoAppColors.secondaryPink,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // JLPT N5 badge (positioned at top-10 -left-2, rotate-6)
            Positioned(
              top: 40,
              left: -8,
              child: Transform.rotate(
                angle: -0.105, // ~-6 degrees in radians
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: CupertinoAppColors.primaryPurple,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'JLPT N5',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UnderlinePainter extends CustomPainter {
  final Color color;

  _UnderlinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Match SVG path: M 20 40 Q 50 35 80 40
    // Scaled to fit the 60x20 size
    final path = Path();
    path.moveTo(12, 12); // 20% of 60 = 12, 50% of 20 = 10, adjusted to 12
    path.quadraticBezierTo(
      30,
      10,
      48,
      12,
    ); // Q 50 35 -> adjusted for smaller size

    canvas.drawPath(path, paint);

    // Draw circle at start (r="3" in SVG)
    final circlePaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(const Offset(12, 12), 2, circlePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
