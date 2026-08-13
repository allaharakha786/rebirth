import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimens.dart';

class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final bottom = AppDimens.bottomSafe(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimens.sp(28),
        0,
        AppDimens.sp(28),
        bottom > 0 ? bottom : 16,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.navBar,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.28),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _NavItem(icon: Icons.auto_awesome, selected: false),
              _NavItem(icon: Icons.self_improvement_rounded, selected: true),
              _NavItem(icon: Icons.show_chart_rounded, selected: false),
              _NavItem(icon: Icons.person_outline_rounded, selected: false),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.icon, required this.selected});

  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: HapticFeedback.selectionClick,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: selected
              ? AppColors.lavender.withValues(alpha: 0.28)
              : Colors.transparent,
        ),
        child: Icon(
          icon,
          size: 22,
          color: selected ? AppColors.lavender : const Color(0xFFBDBDBD),
        ),
      ),
    );
  }
}
