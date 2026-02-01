import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/CommonWidgets/custom_textfield.dart';
import 'package:vendorui/Controllers/Settings/shop_controller.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';
import 'package:vendorui/Views/Settings/MyShop/address_widget.dart';
import 'package:vendorui/Views/Settings/MyShop/banking_widget.dart';
import 'package:vendorui/Views/Settings/MyShop/basic_info_widget.dart';
import 'package:vendorui/Views/Settings/MyShop/bussines_info_widget.dart';
import 'package:vendorui/Views/Settings/MyShop/subscription_widget.dart';

class MyShopview extends StatelessWidget {
  const MyShopview({super.key});

  @override
  Widget build(BuildContext context) {
    // Shared controller vaprun state manage kelyamule profile rate update hoto
    final controller = Get.put(MyShopController());
    final responsive = PhoneResponsive(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => controller.previousStep(),
        ),
      ),
      body: Column(
        children: [
          // 1. Fixed Indicators (Methods vaprun double display honar nahi)
          _buildStepIndicators(controller),

          // 2. Multi-Step Pages (Separate Containers)
          Expanded(
            child: PageView(
              controller: controller.pageController,
              physics: const NeverScrollableScrollPhysics(), // User ne swipe karu naye mhanun
              children: [
                BasicInfoWidget(controller: controller, responsive: responsive),  // Step 1
                BusinessInfoWidget(controller: controller, responsive: responsive), // Step 2
                AddressInfoWidget(controller: controller, responsive: responsive),  // Step 3
                BankingInfoWidget(controller: controller, responsive: responsive),  // Step 4
                SubscriptionWidget(controller: controller, responsive: responsive), // Step 5
              ],
            ),
          ),
        ],
      ),
      // 3. Common Button (Step nusar color badalto)
      bottomNavigationBar: _buildBottomButton(controller),
    );
  }

  // --- MISSING METHOD: _buildStepIndicators ---
  Widget _buildStepIndicators(MyShopController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Obx(() => Row(
        children: List.generate(5, (index) => _buildStepTab(index, controller)),
      )),
    );
  }

  Widget _buildStepTab(int index, MyShopController controller) {
    bool isCompleted = controller.currentStep.value >= index;
    List<Color> stepColors = [
      const Color(0xFF42A5F5), // Blue
      const Color(0xFF4CAF50), // Green
      const Color(0xFFFFCC33), // Yellow
      const Color(0xFFFF9800), // Orange
      const Color(0xFFF44336), // Red
    ];

    return Expanded(
      child: Container(
        height: 6,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: isCompleted ? stepColors[index] : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  // --- SEPARATE CONTAINERS (METHODS) ---

  // Widget _buildBasicInfo(MyShopController controller, PhoneResponsive responsive) {
  //   return SingleChildScrollView(
  //     padding: const EdgeInsets.all(20),
  //     child: Container(
  //       padding: const EdgeInsets.all(25),
  //       decoration: _cardDecoration(),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //            _buildHeader("Profile Info", "Tell us about yourself", Icons.person, Colors.blue, responsive),
  //            const SizedBox(height: 25),
  //            CustomTextField(hintText: "Full Name", controller: controller.fullNameController),
  //            const SizedBox(height: 20),
  //            CustomTextField(hintText: "Phone", controller: controller.phoneController, keyboardType: TextInputType.phone),
  //            const SizedBox(height: 20),
  //            CustomTextField(hintText: "Email", controller: controller.emailController, keyboardType: TextInputType.emailAddress),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildBusinessInfo(MyShopController controller, PhoneResponsive responsive) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: _cardDecoration(),
        child: Column(
          children: [
             _buildHeader("Business Info", "Set up your shop", Icons.store, Colors.green, responsive),
             const SizedBox(height: 20),
             CustomTextField(hintText: "Shop Name", controller: controller.shopNameController),
             // ... Baki business fields ithe add kara
          ],
        ),
      ),
    );
  }

  // --- COMMON UI HELPERS ---

  Widget _buildHeader(String title, String sub, IconData icon, Color color, PhoneResponsive responsive) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 15),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CommonText(text: title, sizeType: TextSize.body, responsive: responsive, fontWeight: FontWeight.bold),
          CommonText(text: sub, sizeType: TextSize.extraSmall, responsive: responsive, color: Colors.grey),
        ])
      ],
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(25),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
    );
  }

  Widget _buildBottomButton(MyShopController controller) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Obx(() => ElevatedButton(
        onPressed: () => controller.nextStep(),
        style: ElevatedButton.styleFrom(
          backgroundColor: _getStepColor(controller.currentStep.value),
          minimumSize: const Size(double.infinity, 55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text(controller.currentStep.value == 4 ? "Finish" : "Continue", style: const TextStyle(color: Colors.white)),
      )),
    );
  }

  Color _getStepColor(int step) {
    List<Color> colors = [const Color(0xFF42A5F5), const Color(0xFF4CAF50), const Color(0xFFFFCC33), const Color(0xFFFF9800), const Color(0xFFF44336)];
    return colors[step];
  }

  // Baki 3 pages placeholder mhanun (Yanche complete code tumhi separate methods madhe add karu shakta)
  Widget _buildAddressInfo(c, r) => const Center(child: Text("Address Info Page"));
  Widget _buildBankingInfo(c, r) => const Center(child: Text("Banking Info Page"));
  Widget _buildSubscription(c, r) => const Center(child: Text("Subscription Page"));
}