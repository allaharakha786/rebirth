import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../controllers/journey_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class RebirthAppBar extends StatelessWidget {
  const RebirthAppBar({
    super.key,
    this.showBack = true,
    this.showMenu = true,
    this.showBrand = true,
    this.darkIcons = false,
  });

  final bool showBack;
  final bool showMenu;
  final bool showBrand;
  final bool darkIcons;

  @override
  Widget build(BuildContext context) {
    final color = darkIcons ? AppColors.practiceTitle : AppColors.textPrimary;

    return SizedBox(
      height: 52,
      child: Row(
        children: [
          SizedBox(
            width: 44,
            child: showBack
                ? IconButton(
                    onPressed: () {
                      HapticFeedback.selectionClick();
                      Get.back();
                    },
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                      color: color,
                    ),
                    visualDensity: VisualDensity.compact,
                  )
                : const SizedBox.shrink(),
          ),
          Expanded(
            child: showBrand
                ? Text(
                    'REBIRTH',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.brand.copyWith(
                      color: darkIcons ? AppColors.practiceTitle : AppColors.gold,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          SizedBox(
            width: 44,
            child: showMenu
                ? IconButton(
                    onPressed: () {
                      HapticFeedback.selectionClick();
                      _showMenu();
                    },
                    icon: Icon(
                      Icons.more_horiz_rounded,
                      size: 22,
                      color: color,
                    ),
                    visualDensity: VisualDensity.compact,
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  void _showMenu() {
    Get.bottomSheet(
      Material(
        color: AppColors.card,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 12, 8, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.cardBorder,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(
                  Icons.home_outlined,
                  color: AppColors.lavender,
                ),
                title: Text(
                  'Return home',
                  style: AppTextStyles.inter(color: AppColors.textPrimary),
                ),
                onTap: () {
                  Get.back();
                  Get.find<JourneyController>().returnHome();
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.refresh_rounded,
                  color: AppColors.lavender,
                ),
                title: Text(
                  'Start again',
                  style: AppTextStyles.inter(color: AppColors.textPrimary),
                ),
                onTap: () {
                  Get.back();
                  Get.find<JourneyController>().startAgain();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
