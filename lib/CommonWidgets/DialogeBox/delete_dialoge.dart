import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/CommonWidgets/primary_button.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';
import 'package:get/get.dart';

class DeleteConfirmDialog extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onConfirm;
  final PhoneResponsive responsive;

  const DeleteConfirmDialog({
    super.key,
    required this.title,
    required this.description,
    required this.onConfirm,
    required this.responsive, required String middleText, required String textConfirm, required String textCancel, required Color confirmTextColor, required MaterialColor buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Icon
            Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.delete_outline,
                color: Colors.red,
                size: 30,
              ),
            ),

            const SizedBox(height: 16),

            /// Title
            CommonText(
              text: title,
              responsive: responsive,
              sizeType: TextSize.header,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            /// Description
            CommonText(
              text: description,
              responsive: responsive,
              sizeType: TextSize.caption,
              color: AppColors.textSecondary,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            /// Buttons
            PrimaryButton(
              label: "Delete",
              onPressed: () {
                Get.back(result: true); // ✅ dialog close (GetX)
                onConfirm();            // delete logic
              },
            ),

            const SizedBox(height: 12),

            GestureDetector(
              onTap: () => Get.back(result: false),
              child: CommonText(
                text: "Cancel",
                responsive: responsive,
                sizeType: TextSize.body,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

