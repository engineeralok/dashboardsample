import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';

/// Reusable mascot component for splash screen
/// Displays Minako mascot in a circular container with animations
class SplashMascotWidget extends StatelessWidget {
  final Animation<double> opacity;
  final Animation<double> scale;

  const SplashMascotWidget({
    super.key,
    required this.opacity,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([opacity, scale]),
      builder: (context, child) {
        return Opacity(
          opacity: opacity.value,
          child: Transform.scale(
            scale: scale.value,
            child: Container(
              width: 192,
              height: 192,
              decoration: BoxDecoration(
                color: Colors.transparent,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 20,
                    spreadRadius: 0,
                  ),
                ],
              ),
              padding: const EdgeInsets.all(8),
              child: ClipOval(
                child: Image.asset(
                  AppConstants.splashMascotImage,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback UI if image fails to load
                    return Container(
                      color: const Color(0xFF321a24),
                      child: const Icon(
                        CupertinoIcons.person_fill,
                        size: 100,
                        color: CupertinoColors.white,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
