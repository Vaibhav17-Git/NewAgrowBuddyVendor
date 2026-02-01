import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/CommonWidgets/custom_textfield.dart';
import 'package:vendorui/Controllers/Settings/shop_controller.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class BankingInfoWidget extends StatelessWidget {
  final MyShopController controller;
  final PhoneResponsive responsive;

  const BankingInfoWidget({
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
            decoration: _cardDecoration(),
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
                      child: const Icon(Icons.account_balance_outlined, color: Colors.orange, size: 30),
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: "Banking Information", 
                          sizeType: TextSize.body, 
                          responsive: responsive, 
                          fontWeight: FontWeight.bold
                        ),
                        CommonText(
                          text: "Add your bank details for payments", 
                          sizeType: TextSize.extraSmall, 
                          responsive: responsive, 
                          color: Colors.grey
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 25),

                // 2. Important Information Alert Box
                _buildWarningBox(),
                const SizedBox(height: 25),

                // 3. Banking Form Fields
                _buildLabel("Account Holder Name*"),
                CustomTextField(
                  hintText: "Enter your account holder name", 
                  controller: controller.accHolderNameController,
                ),
                const SizedBox(height: 20),

                _buildLabel("Account Number*"),
                CustomTextField(
                  hintText: "Enter your account number", 
                  controller: controller.accNumberController,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),

                _buildLabel("Confirm Account Number*"),
                CustomTextField(
                  hintText: "Re-enter your account number", 
                  controller: controller.confirmAccNumberController,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),

                _buildLabel("IFSC Code*"),
                CustomTextField(
                  hintText: "Enter IFSC code", 
                  controller: controller.ifscController,
                ),
                const SizedBox(height: 20),

                _buildLabel("Bank Name*"),
                CustomTextField(
                  hintText: "Enter your bank name", 
                  controller: controller.bankNameController,
                ),
                const SizedBox(height: 20),

                _buildLabel("UPI Number"),
                CustomTextField(
                  hintText: "8888000222@ib", 
                  controller: controller.upiNumberController,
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

  // --- HELPER WIDGETS ---

  Widget _buildWarningBox() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE), // Light red background
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 22),
              const SizedBox(width: 10),
              CommonText(
                text: "Important Information", 
                sizeType: TextSize.caption, 
                responsive: responsive, 
                color: Colors.red, 
                fontWeight: FontWeight.bold
              ),
              const Spacer(),
              const Icon(Icons.close, color: Colors.red, size: 20),
            ],
          ),
          const SizedBox(height: 10),
          CommonText(
            text: "This banking information is only used to display bank details on invoices. It is not used for any other purposes. If you want to show banking details", 
            sizeType: TextSize.extraSmall, 
            responsive: responsive, 
            color: Colors.red.shade700,
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: CommonText(
              text: "This data is fully secured", 
              sizeType: TextSize.extraSmall, 
              responsive: responsive, 
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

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

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(25),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05), 
          blurRadius: 20, 
          offset: const Offset(0, 10)
        )
      ],
    );
  }
}