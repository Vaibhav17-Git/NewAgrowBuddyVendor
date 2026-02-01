

import 'package:flutter/widgets.dart';

class PhoneResponsive {
  final BuildContext context;
  late double _w;
  late double _h;

  PhoneResponsive(this.context) {
    final size = MediaQuery.of(context).size;
    _w = size.width;
    _h = size.height;
  }

  // Existing (DO NOT REMOVE)
  double w(double value) => (_w / 375 * value).clamp(0.1, double.infinity);
  double h(double value) => (_h / 812 * value).clamp(0.1, double.infinity);

  double sp(double value) =>
      ((_w / 375 + _h / 812) / 2 * value).clamp(0.1, double.infinity);

  // ✅ NEW: Width Percentage
  double wp(double percent) =>
      (_w * (percent / 100)).clamp(0.1, double.infinity);

  // ✅ NEW: Height Percentage
  double hp(double percent) =>
      (_h * (percent / 100)).clamp(0.1, double.infinity);
}
