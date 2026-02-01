import 'package:get/get.dart';
import 'package:flutter/material.dart';

class LoginController extends GetxController {
  // --- Observables ---
  var isPasswordVisible = false.obs;
  var isRememberMeChecked = false.obs;
  var isLoading = false.obs; // Login process chalu astana loader sathi

  // --- Controllers ---
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // --- Functions ---

  // Password hide/show karne
  void togglePasswordVisibility() => isPasswordVisible.toggle();

  // Remember me checkbox toggle
  void toggleRememberMe() => isRememberMeChecked.toggle();

  // Main Login Function
  void handleLogin() async {
    String phone = phoneController.text.trim();
    String password = passwordController.text.trim();

    // 1. Basic Validation
    // if (phone.isEmpty || password.isEmpty) {
    //   Get.snackbar(
    //     "Error", 
    //     "please fill in all fields",
    //     snackPosition: SnackPosition.BOTTOM,
    //     backgroundColor: Colors.red.withOpacity(0.8),
    //     colorText: Colors.white,
    //     margin: const EdgeInsets.all(15),
    //   );
    //   return;
    // }

    // 2. Loading Start
    isLoading.value = true;

    try {
      // Ithe tumcha API Call yeil (Future.delayed fakt demo sathi aahe)
      await Future.delayed(const Duration(seconds: 2));

      // 3. Navigation to Dashboard
      // 'offAllNamed' vaparlyamule back history clear hote
      Get.offAllNamed('/navbar'); // Replace with actual route name
      
    } catch (e) {
      Get.snackbar("Login Failed", e.toString());
    } finally {
      // 4. Loading Stop
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    // Memory leak टाळण्यासाठी controllers dispose करा
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}