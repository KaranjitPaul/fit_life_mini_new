import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  // Text fields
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
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value =
        !isConfirmPasswordVisible.value;
  }

  // Login
  void login() {
    if (loginFormKey.currentState!.validate()) {
      // SQLite authentication will be implemented later.
    }
  }

  // Signup
  void signup() {
    if (signupFormKey.currentState!.validate()) {
      // User registration will be implemented later.
    }
  }

  // Guest access
  void continueAsGuest() {
    isGuest.value = true;

    // Dashboard navigation will be connected later.
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.onClose();
  }
}