import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/CommonWidgets/custom_textfield.dart';
import 'package:vendorui/Controllers/Settings/shop_controller.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class BasicInfoWidget extends StatelessWidget {
   MyShopController? controller;
   PhoneResponsive? responsive;

   BasicInfoWidget({super.key,  this.controller, this.responsive});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header logic
            _buildHeader("Profile Info", "Tell us about yourself", Icons.person, Colors.blue),
            const SizedBox(height: 25),
            CustomTextField(
              hintText: "Full Name", 
              controller: controller!.fullNameController, //
              keyboardType: TextInputType.name,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: "Phone", 
              controller: controller!.phoneController, //
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: "Email", 
              controller: controller!.emailController, //
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(String title, String sub, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 15),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CommonText(text: title, sizeType: TextSize.body, responsive: responsive!, fontWeight: FontWeight.bold),
          CommonText(text: sub, sizeType: TextSize.extraSmall, responsive: responsive!, color: Colors.grey),
        ])
      ],
    );
  }
}