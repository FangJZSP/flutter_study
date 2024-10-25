import 'package:flutter/animation.dart';

extension SafeAnimationController on AnimationController {
  static void safeAction({
    required Function()? action,
    String? actionDesc,
  }) {
    try {
      action?.call();
    } catch (e) {
      print("Animation ${action.toString()} Failed");
    }
  }
}
