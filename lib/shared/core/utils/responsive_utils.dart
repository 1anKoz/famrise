import 'package:flutter/material.dart';

class ResponsiveUtils {
  static double getScaleFactor(BuildContext context) {
    return 0.9 + (getScreenWidth(context) / 2500);
  }

  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  static double getTextScaleFactor(BuildContext context) {
    final baseFactor = getScaleFactor(context);
    return isLandscape(context) ? baseFactor * 0.9 : baseFactor;
  }

  static double scale(double size, BuildContext context) {
    return size * getScaleFactor(context);
  }

  static double scaleAdaptive(double size, BuildContext context,
      {double landscapeMultiplier = 0.8}) {
    final baseFactor = getScaleFactor(context);
    return size *
        (isLandscape(context) ? baseFactor * landscapeMultiplier : baseFactor);
  }

  static int getResponsiveGridCount(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape = ResponsiveUtils.isLandscape(context);

    if (isLandscape) {
      if (screenWidth > 1200) return 4;
      if (screenWidth > 800) return 3;
      return 2;
    } else {
      if (screenWidth > 600) return 3;
      return 2;
    }
  }

  static EdgeInsets getResponsivePadding(BuildContext context,
      {double base = 16.0}) {
    final padding = scale(base, context);
    return EdgeInsets.all(padding);
  }

  static EdgeInsets getResponsiveMargin(BuildContext context,
      {double base = 16.0, bool horizontal = false, bool vertical = false}) {
    final value = scale(base, context);

    if (horizontal) return EdgeInsets.symmetric(horizontal: value);
    if (vertical) return EdgeInsets.symmetric(vertical: value);
    return EdgeInsets.all(value);
  }
}
