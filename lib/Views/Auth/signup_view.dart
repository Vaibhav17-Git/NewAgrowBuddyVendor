import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/CommonWidgets/custom_textfield.dart';
import 'package:vendorui/CommonWidgets/primary_button.dart';
import 'package:vendorui/Controllers/Auth/signup_controller.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import '../../Utils/phoneResponsive.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    final responsive = PhoneResponsive(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientLight, AppColors.gradientDark],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CommonText(text: "Signup", sizeType: TextSize.header, responsive: responsive, fontWeight: FontWeight.bold),
                        const SizedBox(height: 8),
                        CommonText(text: "Bring the market to your fingertips", sizeType: TextSize.body, responsive: responsive, color: AppColors.textSecondary),
                        const SizedBox(height: 35),

                        // Phone Field
                        _buildLabel("Phone or Email"),
                        CustomTextField(hintText: "Enter Phone Number", controller: controller.phoneController),
                        const SizedBox(height: 20),

                        // Password Field
                        _buildLabel("Password"),
                        Obx(() => CustomTextField(
                          hintText: "Enter Password",
                          controller: controller.passwordController,
                          isPassword: !controller.isPasswordVisible.value,
                          suffixIcon: IconButton(
                            icon: Icon(controller.isPasswordVisible.value ? Icons.visibility : Icons.visibility_off),
                            onPressed: controller.togglePasswordVisibility,
                          ),
                        )),
                        const SizedBox(height: 20),

                        // Confirm Password Field
                        _buildLabel("Confirm Password"),
                        Obx(() => CustomTextField(
                          hintText: "Re-enter Password",
                          controller: controller.confirmPasswordController,
                          isPassword: !controller.isConfirmPasswordVisible.value,
                          suffixIcon: IconButton(
                            icon: Icon(controller.isConfirmPasswordVisible.value ? Icons.visibility : Icons.visibility_off),
                            onPressed: controller.toggleConfirmPasswordVisibility,
                          ),
                        )),

                        const SizedBox(height: 35),
                        
                        PrimaryButton(
                          label: "Signup", 
                          onPressed: () => controller.handleSignup()
                        ),
                        
                        const SizedBox(height: 25),

                        // Footer
                        _buildFooter(responsive),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
      ),
    );
  }

  Widget _buildFooter(PhoneResponsive responsive) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CommonText(text: "Already have an account? ", sizeType: TextSize.body, responsive: responsive),
        GestureDetector(
          onTap: () => Get.back(), // Login var parat janyasathi
          child: CommonText(
            text: "Login", 
            sizeType: TextSize.body, 
            responsive: responsive, 
            color: AppColors.primaryGreen, 
            fontWeight: FontWeight.bold
          ),
        ),
      ],
    );
  }
}