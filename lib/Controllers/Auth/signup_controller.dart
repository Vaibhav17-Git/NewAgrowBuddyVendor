import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SignupController extends GetxController {
  var isPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;
  
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void togglePasswordVisibility() => isPasswordVisible.toggle();
  void toggleConfirmPasswordVisibility() => isConfirmPasswordVisible.toggle();

  void handleSignup() {
    if (phoneController.text.isEmpty || 
        passwordController.text.isEmpty || 
        confirmPasswordController.text.isEmpty) {
      Get.snackbar("Error", "Sarv mahiti bharne aavshyak aahe", 
          snackPosition: SnackPosition.BOTTOM);
    } else if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar("Error", "Passwords match hot nahit", 
          snackPosition: SnackPosition.BOTTOM);
    } else {
      print("Signing up...");
    }
  }
}