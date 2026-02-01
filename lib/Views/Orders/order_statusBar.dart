import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/Controllers/Home/StatusBar_controller.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import '../../Utils/phoneResponsive.dart';

class StatusTabBar extends StatelessWidget {
  final PhoneResponsive responsive;

  const StatusTabBar({super.key, required this.responsive});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<StatusbarController>();
    final List<String> tabs = ["New", "Accepted", "Ready to pick", "Out For Delivery" , "Completed", "Cancelled"];

    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: tabs.length,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemBuilder: (context, index) {
          return Obx(() {
            bool isSelected = controller.selectedTabIndex.value == index;
            return GestureDetector(
              onTap: () => controller.changeTab(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryGreen : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? AppColors.primaryGreen : Colors.grey.shade300,
                  ),
                  boxShadow: isSelected 
                    ? [BoxShadow(color: AppColors.primaryGreen.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] 
                    : [],
                ),
                child: Center(
                  child: CommonText(
                    text: tabs[index],
                    sizeType: TextSize.caption,
                    responsive: responsive,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }
}