import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../theme/cupertino_colors.dart';
import '../theme/cupertino_spacing.dart';
import '../theme/cupertino_shadows.dart';
import '../constants/app_dimensions.dart';
import '../utils/haptic_feedback_utils.dart';

enum NavItem { home, lessons, progress, more }

class BottomNavBar extends StatelessWidget {
  final NavItem currentItem;

  const BottomNavBar({super.key, required this.currentItem});

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final backgroundColor = AppTheme.getTabBarBackground(brightness);
    final border = AppTheme.getTabBarBorder(brightness);
    final activeColor = AppTheme.tabBarActiveColor;
    final inactiveColor = AppTheme.tabBarInactiveColor;

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: border,
        boxShadow: CupertinoAppShadows.navigationShadow,
      ),
      child: SafeArea(
        top: false,
        child: Container(
          height: AppDimensions.tabBarHeight,
          padding: CupertinoAppSpacing.paddingHorizontalSmall,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                icon: CupertinoIcons.home,
                label: 'होम',
                item: NavItem.home,
                route: '/',
                isSelected: currentItem == NavItem.home,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
              _buildNavItem(
                context,
                icon: CupertinoIcons.book,
                label: 'पाठ',
                item: NavItem.lessons,
                route: '/lessons',
                isSelected: currentItem == NavItem.lessons,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
              _buildNavItem(
                context,
                icon: CupertinoIcons.chart_bar,
                label: 'प्रगति',
                item: NavItem.progress,
                route: '/progress',
                isSelected: currentItem == NavItem.progress,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
              _buildNavItem(
                context,
                icon: CupertinoIcons.ellipsis,
                label: 'अधिक',
                item: NavItem.more,
                route: '/progress', // TODO: Add more page
                isSelected: currentItem == NavItem.more,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required NavItem item,
    required String route,
    required bool isSelected,
    required Color activeColor,
    required Color inactiveColor,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (!isSelected) {
            HapticFeedbackUtils.selectionClick();
            context.go(route);
          }
        },
        child: Container(
          padding: CupertinoAppSpacing.paddingAllSmall,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected ? activeColor : inactiveColor,
                size: AppDimensions.iconMedium,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle
                    ?.copyWith(
                      color: isSelected ? activeColor : inactiveColor,
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
