import 'package:flutter/cupertino.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../../../core/theme/cupertino_shadows.dart';
import '../../../../core/utils/haptic_feedback_utils.dart';

class FeatureCard extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);

    return GestureDetector(
      onTap: () {
        HapticFeedbackUtils.lightImpact();
        onTap();
      },
      child: Container(
        padding: CupertinoAppSpacing.paddingAllLarge,
        decoration: BoxDecoration(
          color: colorScheme.cardBackground,
          borderRadius: CupertinoAppSpacing.borderRadiusMedium,
          boxShadow: CupertinoAppShadows.cardShadow,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              icon,
              style: const TextStyle(fontSize: 48),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: CupertinoTheme.of(context).textTheme.actionTextStyle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

