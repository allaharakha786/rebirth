import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/journey_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_dimens.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_background.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/rebirth_app_bar.dart';

class AffirmationView extends StatelessWidget {
  const AffirmationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JourneyController>();

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: OverflowSafePage(
            padding: AppDimens.pageInsets,
            header: Column(
              children: [
                const RebirthAppBar(),
                Obx(
                  () => Text(
                    controller.journeyLabel,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.inter(
                      size: 12,
                      weight: FontWeight.w500,
                      color: AppColors.textPrimary,
                      letterSpacing: 2.4,
                    ),
                  ),
                ),
              ],
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(vertical: AppDimens.sp(12)),
              child: Obx(() {
                final item = controller.safeContent;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '“${item.affirmation}”',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.quote,
                    ),
                    SizedBox(height: AppDimens.sp(28)),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimens.sp(22),
                        vertical: AppDimens.sp(22),
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF161616).withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFF2A2A2A)),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Reflect',
                            style: AppTextStyles.inter(
                              size: 13,
                              color: AppColors.textMuted,
                            ),
                          ),
                          SizedBox(height: AppDimens.sp(10)),
                          Text(
                            item.reflectPrompt,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.playfair(
                              size: 16,
                              weight: FontWeight.w500,
                              style: FontStyle.italic,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ),
            footer: Padding(
              padding: EdgeInsets.only(bottom: pageBottomPadding(context)),
              child: GradientButton(
                label: 'Continue',
                onTap: controller.continueFromAffirmation,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
