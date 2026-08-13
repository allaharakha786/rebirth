import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../controllers/journey_controller.dart';
import '../../services/identity_normalizer.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_dimens.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_background.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/rebirth_app_bar.dart';

class IdentityView extends StatelessWidget {
  const IdentityView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JourneyController>();
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        child: SafeArea(
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Obx(() {
              final isIam = controller.isIamPath;
              return OverflowSafePage(
                padding: AppDimens.pageInsets,
                header: const RebirthAppBar(showBrand: false, showMenu: false),
                body: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      controller.introTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.playfair(
                        size: 22,
                        weight: FontWeight.w500,
                        height: 1.3,
                      ),
                    ),
                    SizedBox(height: AppDimens.sp(12)),
                    Text(
                      controller.introMessage,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body,
                    ),
                    SizedBox(height: AppDimens.sp(48)),
                    Text(
                      controller.displayWord,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.playfair(
                        size: 42,
                        weight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    if (isIam) ...[
                      SizedBox(height: AppDimens.sp(8)),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 260),
                        child: Semantics(
                          label: 'Declare your identity',
                          textField: true,
                          child: TextField(
                            autofocus: true,
                            controller: controller.identityInput,
                            focusNode: controller.identityFocus,
                            textAlign: TextAlign.center,
                            textCapitalization: TextCapitalization.sentences,
                            cursorColor: AppColors.lavender,
                            maxLength: IdentityNormalizer.maxLength,
                            inputFormatters: const [_SingleSpaceFormatter()],
                            style: AppTextStyles.playfair(
                              size: 22,
                              weight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                            decoration: InputDecoration(
                              hintText: 'a musician',
                              counterText: '',
                              hintStyle: AppTextStyles.playfair(
                                size: 22,
                                weight: FontWeight.w400,
                                color: AppColors.textMuted,
                              ),
                              enabledBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFF3A3A3A),
                                ),
                              ),
                              focusedBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColors.lavender,
                                ),
                              ),
                            ),
                            onChanged: (_) => controller.update(),
                            onSubmitted: (_) => controller.continueFromNeed(),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                footer: Padding(
                  padding: EdgeInsets.only(
                    bottom: keyboard > 0 ? 12 : pageBottomPadding(context),
                  ),
                  child: GetBuilder<JourneyController>(
                    builder: (c) => GradientButton(
                      label: 'Continue',
                      enabled: c.canContinueFromNeed,
                      onTap: c.continueFromNeed,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _SingleSpaceFormatter extends TextInputFormatter {
  const _SingleSpaceFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final collapsed = newValue.text.replaceAll(RegExp(r'\s+'), ' ');
    if (collapsed == newValue.text) return newValue;
    return newValue.copyWith(
      text: collapsed,
      selection: TextSelection.collapsed(offset: collapsed.length),
    );
  }
}
