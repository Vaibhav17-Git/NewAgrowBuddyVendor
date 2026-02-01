import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/Controllers/Navbar/navbar_controller.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavbarController>();

    return Container(
      margin: const EdgeInsets.all(20),
      height: 70,
      decoration: BoxDecoration(
        color: AppColors.gradientLight, // Dark background image pramane
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_rounded, "Home", 0, controller),
              _buildNavItem(Icons.shopping_cart, "MY Orders", 1, controller),
              _buildNavItem(Icons.inventory_2_rounded, "Inventoty", 2, controller),
              _buildNavItem(Icons.discount, "Offers", 3, controller),
              _buildNavItem(Icons.person_rounded, "Profile", 4, controller),
            ],
          )),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, NavbarController controller) {
    bool isSelected = controller.currentIndex.value == index;
    Color activeColor = AppColors.primaryGreen; // Blue color image pramane

    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Varche indicator line (fakt selected sathi)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 3,
            width: isSelected ? 20 : 0,
            decoration: BoxDecoration(
              color: activeColor,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 8),
          Icon(
            icon,
            color: isSelected ? activeColor : Colors.black,
            size: 26,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? activeColor : Colors.black,
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}