import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/journey_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_dimens.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_background.dart';
import '../../widgets/gradient_button.dart';

class CompletedView extends StatelessWidget {
  const CompletedView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JourneyController>();

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: OverflowSafePage(
            padding: AppDimens.pageInsets,
            body: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'The journey pauses here.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.playfair(
                    size: 16,
                    weight: FontWeight.w500,
                    color: AppColors.lavender,
                    style: FontStyle.italic,
                  ),
                ),
                SizedBox(height: AppDimens.sp(18)),
                Text(
                  'Take what you needed.\nNow go live it.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.playfair(
                    size: 32,
                    weight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ],
            ),
            footer: Padding(
              padding: EdgeInsets.only(
                bottom: pageBottomPadding(context, extra: 24),
              ),
              child: Column(
                children: [
                  GradientButton(
                    label: 'Start again',
                    trailing: Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        color: Color(0xFF2A2433),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.refresh_rounded,
                        size: 14,
                        color: AppColors.lavenderSoft,
                      ),
                    ),
                    onTap: controller.startAgain,
                  ),
                  SizedBox(height: AppDimens.sp(12)),
                  OutlinePillButton(
                    label: 'Return to home',
                    onTap: controller.returnHome,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
