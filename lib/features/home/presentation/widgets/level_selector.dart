import 'package:flutter/cupertino.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../../../core/utils/haptic_feedback_utils.dart';

class LevelSelector extends StatelessWidget {
  final String selectedLevel;
  final Function(String) onLevelChanged;

  const LevelSelector({
    super.key,
    required this.selectedLevel,
    required this.onLevelChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildLevelButton(
            context,
            AppConstants.levelBeginner,
            AppConstants.beginnerHindi,
            '🌱',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildLevelButton(
            context,
            AppConstants.levelIntermediate,
            AppConstants.intermediateHindi,
            '🌿',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildLevelButton(
            context,
            AppConstants.levelAdvanced,
            AppConstants.advancedHindi,
            '🌳',
          ),
        ),
      ],
    );
  }

  Widget _buildLevelButton(
    BuildContext context,
    String level,
    String label,
    String emoji,
  ) {
    final isSelected = selectedLevel == level;
    final brightness = CupertinoTheme.brightnessOf(context);
    final colorScheme = CupertinoAppColors.getScheme(brightness);

    return GestureDetector(
      onTap: () {
        HapticFeedbackUtils.selectionClick();
        onLevelChanged(level);
      },
      child: Container(
        padding: CupertinoAppSpacing.paddingVertical,
        decoration: BoxDecoration(
          color: isSelected
              ? CupertinoAppColors.primaryPurple
              : colorScheme.cardBackground,
          borderRadius: CupertinoAppSpacing.borderRadiusMedium,
        ),
        child: Column(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle?.copyWith(
                    color: isSelected
                        ? CupertinoColors.white
                        : CupertinoAppColors.textSecondary,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

