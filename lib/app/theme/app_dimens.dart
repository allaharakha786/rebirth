import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class AppDimens {
  AppDimens._();

  static const designWidth = 390.0;
  static const designHeight = 844.0;

  static double get width {
    try {
      final w = Get.width;
      return w == 0 ? designWidth : w;
    } catch (_) {
      return designWidth;
    }
  }

  static double get height {
    try {
      final h = Get.height;
      return h == 0 ? designHeight : h;
    } catch (_) {
      return designHeight;
    }
  }

  static double get scale {
    return (width / designWidth).clamp(0.86, 1.18);
  }

  static double sp(double value) => value * scale;

  static double get pagePadding => sp(24);
  static double get cardRadius => 16;
  static double get cardGap => sp(12);
  static double get buttonHeight => 56;
  static double get pillRadius => 50;

  static EdgeInsets get pageInsets =>
      EdgeInsets.symmetric(horizontal: pagePadding);

  static double bottomSafe(BuildContext context) {
    return MediaQuery.paddingOf(context).bottom;
  }
}
