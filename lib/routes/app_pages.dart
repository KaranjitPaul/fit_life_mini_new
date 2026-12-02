import 'package:fit_life_mini_new/views/home_screen.dart';
import 'package:fit_life_mini_new/views/guest_screen.dart';
import 'package:fit_life_mini_new/views/signup_screen.dart';
import 'package:fit_life_mini_new/views/login_screen.dart';
import 'package:fit_life_mini_new/views/onboarding_screen.dart';
import 'package:fit_life_mini_new/views/splash_screen.dart';

import 'package:get/get.dart';
import 'package:fit_life_mini_new/routes/app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: (() => SplashScreen())),
    GetPage(name: AppRoutes.onboarding, page: (() => OnboardingScreen())),
    GetPage(name: AppRoutes.login, page: (() => LoginScreen())),
    GetPage(name: AppRoutes.signup, page: (() => SignupScreen())),
    GetPage(name: AppRoutes.guest, page: (() => GuestScreen())),
    GetPage(name: AppRoutes.home, page: (() => HomeScreen())),
  ];
}
