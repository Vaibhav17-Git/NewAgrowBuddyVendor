import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/CommonWidgets/custom_textfield.dart';
import 'package:vendorui/Controllers/Settings/shop_controller.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class AddressInfoWidget extends StatelessWidget {
  final MyShopController controller;
  final PhoneResponsive responsive;

  const AddressInfoWidget({
    super.key, 
    required this.controller, 
    required this.responsive
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05), 
                  blurRadius: 20, 
                  offset: const Offset(0, 10)
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Header Section
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50, 
                        borderRadius: BorderRadius.circular(15)
                      ),
                      child: const Icon(Icons.location_on_rounded, color: Colors.orange, size: 30),
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: "Address Information", 
                          sizeType: TextSize.body, 
                          responsive: responsive, 
                          fontWeight: FontWeight.bold
                        ),
                        CommonText(
                          text: "Where is your business located", 
                          sizeType: TextSize.extraSmall, 
                          responsive: responsive, 
                          color: Colors.grey
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 35),

                // 2. Form Fields (image_cdd7d5.png pramane)
                
                _buildLabel("Owner Address*"),
                CustomTextField(
                  hintText: "Enter your address", 
                  controller: controller.ownerAddressController,
                  keyboardType: TextInputType.streetAddress,
                ),
                const SizedBox(height: 20),

                _buildLabel("Building Name*"),
                CustomTextField(
                  hintText: "Enter building name", 
                  controller: controller.countryController, // Reusing controller for building name as per your previous setup
                ),
                const SizedBox(height: 20),

                // Row for Shop Number and Area
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel("Shop Number*"),
                          CustomTextField(hintText: "Shop number", controller: TextEditingController()), // Add controller in MyShopController
                        ],
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel("Area*"),
                          CustomTextField(hintText: "Enter your area", controller: TextEditingController()), // Add controller in MyShopController
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Row for Village and City
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel("Village*"),
                          CustomTextField(hintText: "Enter your city", controller: TextEditingController()),
                        ],
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel("City*"),
                          CustomTextField(hintText: "Enter your city", controller: controller.cityController),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Row for State and Pincode
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel("State*"),
                          CustomTextField(hintText: "Enter your state", controller: controller.stateController),
                        ],
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel("Pincode*"),
                          CustomTextField(
                            hintText: "Enter pincode", 
                            controller: controller.pincodeController,
                            keyboardType: TextInputType.number,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // --- HELPER METHODS ---

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: CommonText(
        text: text, 
        sizeType: TextSize.extraSmall, 
        responsive: responsive, 
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}