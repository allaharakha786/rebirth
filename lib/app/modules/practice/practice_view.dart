import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/journey_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_dimens.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_background.dart';
import '../../widgets/brand_icons.dart';
import '../../widgets/floating_nav_bar.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/rebirth_app_bar.dart';

class PracticeView extends StatelessWidget {
  const PracticeView({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomNavSpace = 88 + AppDimens.bottomSafe(context);

    return Scaffold(
      extendBody: true,
      body: AppBackground(
        light: true,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: RebirthAppBar(darkIcons: true),
              ),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    AppDimens.pagePadding,
                    AppDimens.sp(8),
                    AppDimens.pagePadding,
                    bottomNavSpace,
                  ),
                  children: [
                    Text(
                      'Your practice for today',
                      style: AppTextStyles.playfair(
                        size: 30,
                        weight: FontWeight.w700,
                        color: AppColors.practiceTitle,
                        height: 1.15,
                      ),
                    ),
                    SizedBox(height: AppDimens.sp(10)),
                    Text(
                      'Transformation happens through small consistent actions.',
                      style: AppTextStyles.inter(
                        size: 14.5,
                        color: AppColors.practiceSubtitle,
                        height: 1.45,
                      ),
                    ),
                    SizedBox(height: AppDimens.sp(28)),
                    const _PracticeCard(),
                    SizedBox(height: AppDimens.sp(16)),
                    const _SecondaryCard(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const FloatingNavBar(),
    );
  }
}

class _PracticeCard extends StatelessWidget {
  const _PracticeCard();

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JourneyController>();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        AppDimens.sp(24),
        AppDimens.sp(28),
        AppDimens.sp(24),
        AppDimens.sp(22),
      ),
      decoration: BoxDecoration(
        color: AppColors.practiceCard,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Obx(() {
        final item = controller.safeContent;
        final done = controller.practiceCompleted.value;
        return Column(
          children: [
            const PracticePenIcon(),
            SizedBox(height: AppDimens.sp(22)),
            Text(
              item.dailyPractice,
              textAlign: TextAlign.center,
              style: AppTextStyles.playfair(
                size: 24,
                weight: FontWeight.w700,
                height: 1.25,
              ),
            ),
            SizedBox(height: AppDimens.sp(16)),
            Text(
              item.practiceSupport,
              textAlign: TextAlign.center,
              style: AppTextStyles.playfair(
                size: 14,
                weight: FontWeight.w400,
                color: AppColors.textSecondary,
                style: FontStyle.italic,
                height: 1.4,
              ),
            ),
            SizedBox(height: AppDimens.sp(24)),
            GradientButton(
              label: done ? 'Completed' : "I'll do this",
              trailing: Icon(
                done ? Icons.check_rounded : Icons.arrow_forward_rounded,
                size: 18,
                color: AppColors.buttonText,
              ),
              onTap: controller.completePractice,
            ),
          ],
        );
      }),
    );
  }
}

class _SecondaryCard extends StatelessWidget {
  const _SecondaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6B6762), Color(0xFF3E3C3A), Color(0xFF2A2928)],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: 0.06),
              Colors.black.withValues(alpha: 0.28),
            ],
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            'Return tomorrow. The path is built in repetition.',
            style: AppTextStyles.playfair(
              size: 16,
              weight: FontWeight.w500,
              color: AppColors.textPrimary,
              height: 1.35,
            ),
          ),
        ),
      ),
    );
  }
}
