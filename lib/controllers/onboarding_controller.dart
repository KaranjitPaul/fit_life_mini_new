import 'package:fit_life_mini_new/models/onboarding_model.dart';
import 'package:fit_life_mini_new/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();

  final RxInt currentPage = 0.obs;
  final List<OnboardingModel> onboardingPages = [
    const OnboardingModel(
      icon: Icons.directions_run,
      title: 'Track Your Workouts',
      subtitle: 'Monitor your exercise routines and progress.',
    ),
    const OnboardingModel(
      icon: Icons.flag_rounded,
      title: 'Set Fitness Goals',
      subtitle: 'Define your personal fitness targets.',
    ),
    const OnboardingModel(
      icon: Icons.bar_chart_rounded,
      title: 'View Activity Stats',
      subtitle: 'See your daily and weekly activity trends.',
    ),
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void skip() {
    Get.offAllNamed(AppRoutes.login);
  }

  void getStarted() {
    Get.offNamed(AppRoutes.login);
  }

  void nextPage() {
    if (currentPage.value < onboardingPages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      getStarted();
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
