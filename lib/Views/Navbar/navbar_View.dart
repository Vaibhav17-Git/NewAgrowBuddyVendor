import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/Controllers/Navbar/navbar_controller.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Views/Home/home_view.dart';
import 'package:vendorui/Views/Inventory/inventory_view.dart';
import 'package:vendorui/Views/Navbar/custom_navbar.dart';
import 'package:vendorui/Views/Offers/offer_view.dart';
import 'package:vendorui/Views/Settings/setting_View.dart';

class NavbarView extends StatelessWidget {
  const NavbarView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavbarController());

    // Screens chi list (Hya tumchya vegya screens asavyat)
    final List<Widget> screens = [
      const HomeView(),
      const Center(child: Text("Accounts Screen")),
      const InventoryView(),
      const MyOffersView(),
      const SettingsView(),
    ];

    return Scaffold(
      backgroundColor: AppColors.surface, // Dark background color
      body: Stack(
        children: [
          // Main Content
          Obx(() => IndexedStack(
                index: controller.currentIndex.value,
                children: screens,
              )),
          
          // Custom Bottom Navigation Bar at the bottom
          const Align(
            alignment: Alignment.bottomCenter,
            child: CustomNavBar(),
          ),
        ],
      ),
    );
  }
}