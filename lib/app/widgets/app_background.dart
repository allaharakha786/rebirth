import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimens.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child, this.light = false});

  final Widget child;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: light ? AppColors.practiceBg : AppColors.background,
        gradient: light
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFD2CFCB), Color(0xFFBDB9B4)],
              )
            : AppColors.screenGlow,
      ),
      child: child,
    );
  }
}

/// Pins [header] and [footer]. [body] is centered and scrolls if the
/// screen is too short, so the layout cannot overflow.
class OverflowSafePage extends StatelessWidget {
  const OverflowSafePage({
    super.key,
    this.header,
    required this.body,
    required this.footer,
    this.padding,
  });

  final Widget? header;
  final Widget body;
  final Widget footer;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Column(
        children: [
          ?header,
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Center(child: body),
                  ),
                );
              },
            ),
          ),
          footer,
        ],
      ),
    );
  }
}

double pageBottomPadding(BuildContext context, {double extra = 16}) {
  return extra + AppDimens.bottomSafe(context);
}
