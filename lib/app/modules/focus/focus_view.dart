import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/journey_controller.dart';
import '../../data/models/focus_option.dart';
import '../../theme/app_dimens.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_background.dart';
import '../../widgets/focus_card.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/rebirth_app_bar.dart';

class FocusView extends StatelessWidget {
  const FocusView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JourneyController>();
    final bottom = AppDimens.bottomSafe(context);

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: RebirthAppBar(),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppDimens.pagePadding,
                  AppDimens.sp(8),
                  AppDimens.pagePadding,
                  0,
                ),
                child: Column(
                  children: [
                    Text(
                      'What do you need right now?',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.screenTitle,
                    ),
                    SizedBox(height: AppDimens.sp(10)),
                    Text(
                      'Select the focal point for your current Journey. This will shape your immediate path.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body,
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppDimens.sp(18)),
              Expanded(
                child: Obx(() {
                  final selected = controller.selectedPath.value;
                  return ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      AppDimens.pagePadding,
                      0,
                      AppDimens.pagePadding,
                      12,
                    ),
                    itemCount: FocusCatalog.options.length,
                    separatorBuilder: (_, _) =>
                        SizedBox(height: AppDimens.cardGap),
                    itemBuilder: (context, index) {
                      final option = FocusCatalog.options[index];
                      return FocusCard(
                        option: option,
                        selected: selected == option.id,
                        onTap: () => controller.selectPath(option.id),
                      );
                    },
                  );
                }),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppDimens.pagePadding,
                  8,
                  AppDimens.pagePadding,
                  16 + bottom,
                ),
                child: Obx(
                  () => GradientButton(
                    label: 'Continue',
                    enabled: controller.hasPath,
                    onTap: controller.continueFromCheckIn,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
