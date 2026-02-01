import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/CommonWidgets/custom_textfield.dart';
import 'package:vendorui/Controllers/Settings/shop_controller.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class BusinessInfoWidget extends StatelessWidget {
  final MyShopController controller;
  final PhoneResponsive responsive;

  const BusinessInfoWidget({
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
          // --- SECTION 1: BASIC BUSINESS DETAILS (image_d996f8.png pramane) ---
          Container(
            padding: const EdgeInsets.all(25),
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader("Business Information", "Set up your Business Profile", Icons.storefront_outlined, Colors.green),
                const SizedBox(height: 30),

                // Shop Photo Upload Section
                Center(
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () => controller.selectShopImage(),
                        child: Obx(() => Container(
                          height: 110, width: 110,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.green.withOpacity(0.2)),
                            borderRadius: BorderRadius.circular(20),
                            image: controller.shopImage.value != null 
                              ? DecorationImage(image: FileImage(controller.shopImage.value!), fit: BoxFit.cover)
                              : null,
                          ),
                          child: controller.shopImage.value == null 
                            ? Icon(Icons.add_a_photo_outlined, color: Colors.grey.shade400, size: 40)
                            : null,
                        )),
                      ),
                      const SizedBox(height: 12),
                      CommonText(text: "Upload Shop Photo", sizeType: TextSize.extraSmall, responsive: responsive, fontWeight: FontWeight.bold),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                _buildLabel("Shop Name*"),
                CustomTextField(hintText: "Enter your shop name", controller: controller.shopNameController),
                const SizedBox(height: 20),

                _buildLabel("Vendor Type*"),
                CustomTextField(
                  hintText: "Select vendor", 
                  controller: controller.vendorTypeController,
                  suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                ),
                const SizedBox(height: 20),

                _buildLabel("Shop Address*"),
                CustomTextField(hintText: "Enter your shop address", controller: controller.shopAddressController),
                const SizedBox(height: 20),

                _buildLabel("Shop Description*"),
                CustomTextField(hintText: "Enter shop description", controller: controller.shopDescriptionController, maxLines: 3),
                const SizedBox(height: 20),

                _buildLabel("Working Hours*"),
                CustomTextField(
                  hintText: "Select working hours", 
                  controller: controller.workingHoursController,
                  suffixIcon: const Icon(Icons.access_time_rounded),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // --- SECTION 2: LEGAL DOCUMENTS (image_037078.png pramane) ---
          Container(
            padding: const EdgeInsets.all(25),
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(text: "Legal Documents", sizeType: TextSize.body, responsive: responsive, fontWeight: FontWeight.bold),
                const SizedBox(height: 25),

                _buildDocumentField("GST Number (Optional)", "Enter GST"),
                _buildDocumentField("Shop Act*", "Enter shop act"),
                _buildDocumentField("Aadhar card *", "Enter Aadhar", hasUpload: true),
                _buildDocumentField("Udhyam Aadhar *", "Enter Aadhar", hasUpload: true),
                _buildDocumentField("Pancard *", "Enter Aadhar / Pan number", hasUpload: true),
                _buildDocumentField("FSSAI License (Optional)", "FSSAI License number", hasUpload: true),
                _buildDocumentField("Health Safety Licence (Optional)", "Health Safety license number"),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildHeader(String title, String sub, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
          child: Icon(icon, color: color, size: 30),
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonText(text: title, sizeType: TextSize.body, responsive: responsive, fontWeight: FontWeight.bold),
            CommonText(text: sub, sizeType: TextSize.extraSmall, responsive: responsive, color: Colors.grey),
          ],
        )
      ],
    );
  }

  Widget _buildDocumentField(String label, String hint, {bool hasUpload = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        Row(
          children: [
            Expanded(child: CustomTextField(hintText: hint)),
            if (hasUpload) ...[
              const SizedBox(width: 10),
              Container(
                height: 55, width: 55,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.file_upload_outlined, color: Colors.grey),
              ),
            ]
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: CommonText(text: text, sizeType: TextSize.extraSmall, responsive: responsive, fontWeight: FontWeight.bold),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(25),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
    );
  }
}