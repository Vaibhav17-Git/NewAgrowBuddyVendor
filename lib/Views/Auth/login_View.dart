import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/CommonWidgets/custom_textfield.dart';
import 'package:vendorui/CommonWidgets/primary_button.dart';
import 'package:vendorui/Controllers/Auth/login_controller.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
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
                        CommonText(text: "Login", sizeType: TextSize.header, responsive: responsive, fontWeight: FontWeight.bold),
                        const SizedBox(height: 8),
                        CommonText(text: "Login to manage your fresh stock", sizeType: TextSize.body, responsive: responsive, color: AppColors.textSecondary),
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
                        const SizedBox(height: 15),

                        // Row Fix (Overflow Error Solution)
                        _buildRememberForgotRow(controller, responsive),

                        const SizedBox(height: 30),
                        PrimaryButton(label: "Login", icon: Icons.arrow_forward, onPressed: () => controller.handleLogin()),
                        const SizedBox(height: 25),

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

  Widget _buildRememberForgotRow(LoginController controller, PhoneResponsive responsive) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Obx(() => SizedBox(
                height: 24, width: 24,
                child: Checkbox(
                  value: controller.isRememberMeChecked.value,
                  onChanged: (_) => controller.toggleRememberMe(),
                  activeColor: AppColors.primaryGreen,
                ),
              )),
              const SizedBox(width: 4),
              Flexible(child: CommonText(text: "Remember Me", sizeType: TextSize.caption, responsive: responsive)),
            ],
          ),
        ),
        TextButton(
          onPressed: () {
            
          },
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
          child: CommonText(text: "Forgot Password?", sizeType: TextSize.caption, responsive: responsive, color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildFooter(PhoneResponsive responsive) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CommonText(text: "New to the market? ", sizeType: TextSize.body, responsive: responsive),
        GestureDetector(
          onTap: () {
            // Navigate to Signup Page
            Get.toNamed('/signup');
          },
          child: CommonText(text: "Signup", sizeType: TextSize.body, responsive: responsive, color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}