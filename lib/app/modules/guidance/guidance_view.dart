import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/journey_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_dimens.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_background.dart';
import '../../widgets/brand_icons.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/spiritual_video_slot.dart';

class GuidanceView extends StatelessWidget {
  const GuidanceView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JourneyController>();

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: OverflowSafePage(
            padding: AppDimens.pageInsets,
            header: Padding(
              padding: EdgeInsets.only(top: AppDimens.sp(20)),
              child: Obx(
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
            ),
            body: Obx(() {
              final item = controller.safeContent;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  WaveformIcon(size: AppDimens.sp(96)),
                  SizedBox(height: AppDimens.sp(36)),
                  Text(
                    item.guidance.title,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.quote,
                  ),
                  SizedBox(height: AppDimens.sp(16)),
                  Text(
                    item.guidance.message,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body,
                  ),
                  SpiritualVideoSlot(content: item.guidance),
                ],
              );
            }),
            footer: Padding(
              padding: EdgeInsets.only(bottom: pageBottomPadding(context)),
              child: GradientButton(
                label: 'Continue',
                trailing: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: AppColors.buttonText,
                ),
                onTap: controller.continueFromGuidance,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
