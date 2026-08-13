import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/journey_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_dimens.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_background.dart';
import '../../widgets/gradient_button.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: OverflowSafePage(
            padding: AppDimens.pageInsets,
            header: Padding(
              padding: EdgeInsets.only(top: AppDimens.sp(56)),
              child: Text(
                'REBIRTH',
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.brandLarge,
              ),
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDimens.sp(8)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Reconnect with who you are becoming.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.playfair(
                      size: 22,
                      weight: FontWeight.w500,
                      height: 1.35,
                    ),
                  ),
                  SizedBox(height: AppDimens.sp(16)),
                  Text(
                    'A space for purpose, clarity, and the declaration of your path.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),
            footer: Padding(
              padding: EdgeInsets.only(bottom: pageBottomPadding(context)),
              child: GradientButton(
                label: 'Begin your journey',
                trailing: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: AppColors.buttonText,
                ),
                onTap: () =>
                    Get.find<JourneyController>().continueFromWelcome(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
