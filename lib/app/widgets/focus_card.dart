import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/models/focus_option.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimens.dart';
import '../theme/app_text_styles.dart';
import 'brand_icons.dart';

class FocusCard extends StatelessWidget {
  const FocusCard({
    super.key,
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final FocusOption option;
  final bool selected;
  final VoidCallback onTap;

  IconData get _icon {
    switch (option.id) {
      case 'peace':
        return Icons.self_improvement_rounded;
      case 'clarity':
        return Icons.wb_sunny_outlined;
      case 'motivation':
        return Icons.local_fire_department_outlined;
      case 'confidence':
        return Icons.shield_outlined;
      case 'purpose':
        return Icons.explore_outlined;
      case 'direction':
        return Icons.near_me_rounded;
      default:
        return Icons.auto_awesome;
    }
  }

  @override
  Widget build(BuildContext context) {
    final iconColor = selected ? AppColors.lavender : AppColors.iconMuted;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        borderRadius: BorderRadius.circular(AppDimens.cardRadius),
        child: Ink(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: option.featured ? 32 : 26,
          ),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppDimens.cardRadius),
            border: Border.all(
              color: selected ? AppColors.selectedBorder : AppColors.cardBorder,
              width: selected ? 1.4 : 1,
            ),
          ),
          child: option.featured
              ? Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          AppDimens.cardRadius,
                        ),
                        child: const CustomPaint(painter: _FeaturedSmoke()),
                      ),
                    ),
                    Column(
                      children: [
                        SparkleCluster(size: AppDimens.sp(40)),
                        SizedBox(height: AppDimens.sp(14)),
                        Text(
                          option.label,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.playfair(
                            size: 18,
                            weight: FontWeight.w700,
                            height: 1.25,
                          ),
                        ),
                        if (option.subtitle != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            option.subtitle!,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.inter(
                              size: 13,
                              color: AppColors.textSecondary,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                )
              : Column(
                  children: [
                    Icon(_icon, color: iconColor, size: AppDimens.sp(26)),
                    SizedBox(height: AppDimens.sp(10)),
                    Text(
                      option.label,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.playfair(
                        size: 18,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _FeaturedSmoke extends CustomPainter {
  const _FeaturedSmoke();

  @override
  void paint(Canvas canvas, Size size) {
    const SmokePainter().paint(canvas, size);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
