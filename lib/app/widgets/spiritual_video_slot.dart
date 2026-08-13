import 'package:flutter/material.dart';

import '../data/models/journey_content.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimens.dart';

/// Optional spiritual video slot. Hidden when [content] has no video URL.
/// Ready for a real player later without changing the guidance layout.
class SpiritualVideoSlot extends StatelessWidget {
  const SpiritualVideoSlot({super.key, required this.content});

  final SpiritualContent content;

  @override
  Widget build(BuildContext context) {
    if (!content.hasVideo) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(top: AppDimens.sp(28)),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: const Center(
            child: Icon(
              Icons.play_circle_outline_rounded,
              color: AppColors.lavender,
              size: 48,
            ),
          ),
        ),
      ),
    );
  }
}
