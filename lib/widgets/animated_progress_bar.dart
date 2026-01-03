import 'dart:ui';
import 'package:flutter/cupertino.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/cupertino_colors.dart';

/// Custom animated progress bar for splash screen
/// Displays a shimmer effect with gradient animation
class AnimatedProgressBar extends StatefulWidget {
  final bool isLightMode;

  const AnimatedProgressBar({super.key, required this.isLightMode});

  @override
  State<AnimatedProgressBar> createState() => _AnimatedProgressBarState();
}

class _AnimatedProgressBarState extends State<AnimatedProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _shimmerAnimation = Tween<double>(
      begin: -2.0,
      end: 2.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    // Start animation and loop it
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (context, child) {
        return Container(
          height: 8,
          decoration: BoxDecoration(
            color:
                (widget.isLightMode
                        ? CupertinoColors.black
                        : CupertinoColors.white)
                    .withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Stack(
              children: [
                // Background
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  color:
                      (widget.isLightMode
                              ? CupertinoColors.black
                              : CupertinoColors.white)
                          .withOpacity(0.1),
                ),
                // Shimmer effect with gradient - fill to 100%
                FractionallySizedBox(
                  widthFactor: 1.0,
                  alignment: Alignment.centerLeft,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment(_shimmerAnimation.value, 0),
                        end: Alignment(_shimmerAnimation.value + 1, 0),
                        colors: [
                          const Color(AppConstants.splashAccentPink),
                          CupertinoAppColors.primaryPurple,
                          const Color(AppConstants.splashAccentTeal),
                        ],
                        stops: const [0.0, 0.5, 1.0],
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
