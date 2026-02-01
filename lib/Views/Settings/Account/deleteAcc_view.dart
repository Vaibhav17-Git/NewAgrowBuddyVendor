import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/CommonWidgets/DialogeBox/delete_dialoge.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/CommonWidgets/custom_textfield.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class DeleteAccountView extends StatefulWidget {
  const DeleteAccountView({super.key});

  @override
  State<DeleteAccountView> createState() => _DeleteAccountViewState();
}

class _DeleteAccountViewState extends State<DeleteAccountView> {
  final TextEditingController passwordController = TextEditingController();

  bool isChecked = false;
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final responsive = PhoneResponsive(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: CommonText(
          text: "Delete Account",
          sizeType: TextSize.header,
          responsive: responsive,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔴 Warning Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  CommonText(
                    text: "This action is permanent",
                    sizeType: TextSize.body,
                    responsive: responsive,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: 8),
                  CommonText(
                    text:
                        "Please be aware that deleting your account cannot be undone.",
                    sizeType: TextSize.caption,
                    responsive: responsive,
                    color: Colors.red.shade700,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// 📌 What you will lose
            CommonText(
              text: "What you will lose",
              sizeType: TextSize.body,
              responsive: responsive,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 15),

            _buildLossItem(
              Icons.person_outline,
              "Your profile and data",
              "All of your profile information, activity, and settings will be permanently erased.",
              responsive,
            ),
            _buildLossItem(
              Icons.chat_bubble_outline,
              "Message history",
              "You will lose access to all your conversations and shared media.",
              responsive,
            ),
            _buildLossItem(
              Icons.shopping_cart_outlined,
              "Purchases and subscriptions",
              "Any active subscriptions or purchased content linked to this account will be lost.",
              responsive,
            ),

            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),

            /// 🔐 Confirm identity
            CommonText(
              text: "Confirm your identity",
              sizeType: TextSize.body,
              responsive: responsive,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 8),
            CommonText(
              text:
                  "For your security, please re-enter your password to continue.",
              sizeType: TextSize.extraSmall,
              responsive: responsive,
              color: Colors.grey,
            ),
            const SizedBox(height: 15),

            CustomTextField(
              hintText: "Enter Password",
              controller: passwordController,
              isPassword: !isPasswordVisible,
              suffixIcon: IconButton(
                icon: Icon(
                  isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () =>
                    setState(() => isPasswordVisible = !isPasswordVisible),
              ),
            ),

            const SizedBox(height: 20),

            /// ☑️ Agreement checkbox
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 24,
                  width: 24,
                  child: Checkbox(
                    value: isChecked,
                    activeColor: Colors.red,
                    onChanged: (val) =>
                        setState(() => isChecked = val ?? false),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CommonText(
                    text:
                        "I understand that my account and all associated data will be permanently deleted.",
                    sizeType: TextSize.extraSmall,
                    responsive: responsive,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// ❌ Delete button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isChecked ? _handleDeletion : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  disabledBackgroundColor: Colors.red.withOpacity(0.5),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "Confirm Deletion",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Loss item row
  Widget _buildLossItem(
    IconData icon,
    String title,
    String subTitle,
    PhoneResponsive responsive,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primaryGreen, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: title,
                  sizeType: TextSize.body,
                  responsive: responsive,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 4),
                CommonText(
                  text: subTitle,
                  sizeType: TextSize.extraSmall,
                  responsive: responsive,
                  color: Colors.grey.shade600,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 🧠 Handle deletion + dialog
  void _handleDeletion() {
    if (passwordController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter password to confirm",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    Get.dialog(
      DeleteConfirmDialog(
        title: "Delete Account?",
        middleText: "Are you sure you want to permanently delete your account?",
        textConfirm: "Yes, Delete",
        textCancel: "Cancel",
        confirmTextColor: Colors.white,
        buttonColor: Colors.red,
        responsive: PhoneResponsive(context),
        onConfirm: () {
          //controller.deleteProduct(passwordController.text);
        },
        description: '',
      ),
      barrierDismissible: false,
    );
  }
}
