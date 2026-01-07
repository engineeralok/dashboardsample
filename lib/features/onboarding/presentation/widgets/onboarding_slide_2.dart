import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/cupertino_colors.dart';

/// Second onboarding slide: Practice with Spaced Repetition
class OnboardingSlide2 extends StatelessWidget {
  const OnboardingSlide2({super.key});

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

            // Flashcard illustration - wrapped to allow badge overflow
            SizedBox(
              width: 320, // Allow decorative icons to extend beyond 256
              height: 380, // Allow decorative icons to extend beyond 340
              child: _buildFlashcard(isLightMode),
            ),

            const SizedBox(height: 40),

            // Title
            Text(
              'Practice with',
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
                  CupertinoAppColors.primaryPurple,
                  CupertinoAppColors.secondaryPink,
                ],
              ).createShader(bounds),
              child: Text(
                'Spaced Repetition',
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
              'Our smart system schedules reviews at the perfect time, ensuring you remember vocabulary with less effort.',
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

  Widget _buildFlashcard(bool isLightMode) {
    return SizedBox(
      width: 256,
      height: 340,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none, // Allow decorative icons to overflow
        children: [
          // Background gradient blurs
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              width: 256,
              height: 256,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: CupertinoAppColors.primaryPurple.withAlpha(20),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 128,
              height: 128,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: CupertinoAppColors.secondaryPink.withAlpha(20),
              ),
            ),
          ),

          // Main flashcard
          Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateX(0.05)
              ..rotateY(0.02),
            alignment: Alignment.center,
            child: Container(
              width: 256,
              height: 340,
              decoration: BoxDecoration(
                color: isLightMode
                    ? CupertinoColors.white
                    : const Color(0xFF2C2C2C),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: isLightMode
                      ? const Color(0xFFE5E5EA)
                      : CupertinoColors.white.withAlpha(10),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isLightMode
                        ? Colors.black.withAlpha(8)
                        : Colors.black.withAlpha(30),
                    blurRadius: 32,
                    offset: const Offset(0, 8),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Top section with badge and volume button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: CupertinoAppColors.secondaryPink.withAlpha(
                              10,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'FLASHCARD',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: CupertinoAppColors.secondaryPink,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          onPressed: () {},
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: isLightMode
                                  ? const Color(0xFFF3F4F6)
                                  : CupertinoColors.white.withAlpha(5),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              CupertinoIcons.speaker_2,
                              size: 18,
                              color: CupertinoAppColors.tertiaryTeal,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Kanji character
                    Column(
                      children: [
                        Text(
                          '猫',
                          style: TextStyle(
                            fontSize: 72,
                            fontWeight: FontWeight.bold,
                            color: isLightMode
                                ? const Color(0xFF1F2937)
                                : CupertinoColors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Neko',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: CupertinoAppColors.tertiaryTeal,
                              ),
                            ),
                            Container(
                              width: 4,
                              height: 4,
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: isLightMode
                                    ? const Color(0xFFD1D5DB)
                                    : CupertinoColors.white.withAlpha(30),
                                shape: BoxShape.circle,
                              ),
                            ),
                            Text(
                              'Cat',
                              style: TextStyle(
                                fontSize: 18,
                                color: isLightMode
                                    ? const Color(0xFF6B7280)
                                    : CupertinoColors.white.withAlpha(60),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Rating section
                    Container(
                      padding: const EdgeInsets.only(top: 20),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: isLightMode
                                ? const Color(0xFFF3F4F6)
                                : CupertinoColors.white.withAlpha(5),
                          ),
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'RATE RECALL',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: isLightMode
                                  ? const Color(0xFF9CA3AF)
                                  : CupertinoColors.white.withAlpha(40),
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(5, (index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 2,
                                ),
                                child: Icon(
                                  CupertinoIcons.star_fill,
                                  size: 20,
                                  color: index < 4
                                      ? const Color(0xFFFFD700)
                                      : isLightMode
                                      ? const Color(0xFFD1D5DB)
                                      : CupertinoColors.white.withAlpha(20),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Decorative icons
          Positioned(
            top: -12,
            right: -20,
            child: Transform.rotate(
              angle: 0.2,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isLightMode
                      ? CupertinoColors.white
                      : const Color(0xFF383838),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(10),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                  border: Border.all(
                    color: isLightMode
                        ? const Color(0xFFE5E5EA)
                        : CupertinoColors.white.withAlpha(10),
                  ),
                ),
                child: Icon(
                  CupertinoIcons.clock,
                  color: CupertinoAppColors.secondaryPink,
                  size: 20,
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 48,
            left: -24,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isLightMode
                    ? CupertinoColors.white
                    : const Color(0xFF383838),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(10),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
                border: Border.all(
                  color: isLightMode
                      ? const Color(0xFFE5E5EA)
                      : CupertinoColors.white.withAlpha(10),
                ),
              ),
              child: Icon(
                CupertinoIcons.clock,
                color: CupertinoAppColors.primaryPurple,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
