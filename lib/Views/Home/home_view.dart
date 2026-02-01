import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/Controllers/Home/StatusBar_controller.dart';
import 'package:vendorui/Views/Home/appbar.dart';
import 'package:vendorui/Views/Home/earning_card.dart';
import 'package:vendorui/Views/Home/home_carosal.dart';
import 'package:vendorui/Views/Orders/order_statusBar.dart';
import '../../Utils/phoneResponsive.dart'; // Tumcha responsive path

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Responsive instance banva
    final responsive = PhoneResponsive(context);
    final controller = Get.put(StatusbarController());

    return Scaffold(
      backgroundColor: Colors.white,

      // 2. Apan banavlela Custom AppBar ithe call kara
      appBar: CustomHomeAppBar(responsive: responsive),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),

            const HomeCarousel(),

            SizedBox(height: 10),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Today's Overview",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const OverviewSummaryCard(totalOrders: "12", totalSales: "4,500"),

            // --- STATUS TAB BAR ---
            StatusTabBar(responsive: responsive),

            const SizedBox(height: 20),

            // --- TAB CONTENT (Hya cards apan nantar banvu) ---
            Obx(() {
              // Selected index nusar content switch hoil
              switch (controller.selectedTabIndex.value) {
                case 0:
                  return const Center(child: Text("New Orders List"));
                case 1:
                  return const Center(child: Text("In Progress List"));
                case 2:
                  return const Center(child: Text("Ready Orders List"));
                case 3:
                  return const Center(child: Text("Out for Delivery List"));
                  case 4:
                return const Center(child: Text("Completed Orders List"));
                  case 5:
                return const Center(child: Text("Cancelled Orders List"));
                default:
                  return const SizedBox();
              }
            }),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
