import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';

class AuthController extends GetxController {
  // Text controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Form keys
  final loginFormKey = GlobalKey<FormState>();
  final signupFormKey = GlobalKey<FormState>();

  // Reactive states
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  final isGuest = false.obs;
  final isLoggedIn = false.obs;

  // Password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.toggle();
  }

  // Login
  void login() {
    if (!loginFormKey.currentState!.validate()) return;

    // TODO: Authenticate user using SQLite.
  }

  // Signup
  void signup() {
    if (!signupFormKey.currentState!.validate()) return;

    // TODO: Register user using SQLite.
  }

  // Guest access
  void continueAsGuest() {
    isGuest.value = true;
    isLoggedIn.value = false;

    Get.offAllNamed(AppRoutes.home);
  }

  // Reset authentication state
  void resetAuthState() {
    isGuest.value = false;
    isLoggedIn.value = false;

    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();

    isPasswordVisible.value = false;
    isConfirmPasswordVisible.value = false;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.onClose();
  }
}
