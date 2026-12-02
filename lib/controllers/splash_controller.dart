import 'dart:async';

import 'package:get/get.dart';

import 'package:fit_life_mini_new/routes/app_routes.dart';

class SplashController extends GetxController {
  Timer? _timer;
  @override
  void onReady() {
      _timer = Timer(Duration(seconds: 2), () {
      Get.offNamed(AppRoutes.onboarding);
    });
    super.onReady();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
