import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/CommonWidgets/DialogeBox/delete_dialoge.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Views/Settings/settingTile_Widget.dart';
import '../../Utils/phoneResponsive.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = PhoneResponsive(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: AppColors.gradientDark,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: CommonText(
          text: "Settings",
          sizeType: TextSize.header,
          responsive: responsive,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            // 1. Profile Completion Card
            _buildProfileCard(responsive),
            const SizedBox(height: 15),

            // 2. Subscription Card
            _buildSubscriptionCard(responsive),
            const SizedBox(height: 15),

            // 3. My Business Section
            _buildSection(
              title: "My Business",
              responsive: responsive,
              children: [
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.store_rounded,
                  title: "My Shop",
                  subtitle: "Name, Location, Operating Hours",
                  onTap: () {
                    Get.toNamed('/myshop');
                  },
                ),
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.inventory_2_outlined,
                  title: "Manage Inventory",
                  subtitle: "Add product, manage stocks",
                  onTap: () {},
                ),
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.access_time_rounded,
                  title: "Working Hours",
                  subtitle: "Set working hours",
                  onTap: () {},
                ),
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.delivery_dining_rounded,
                  title: "Delivery Partner",
                  subtitle: "Manage delivery partner",
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 15),

            // 4. Payouts Section
            _buildSection(
              title: "Payouts",
              responsive: responsive,
              children: [
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.account_balance_wallet_outlined,
                  title: "Payout Methods",
                  subtitle: "Bank accounts, UPI id",
                  onTap: () {},
                ),
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.history_rounded,
                  title: "Transaction Log",
                  subtitle: "View past earnings and payouts",
                  onTap: () {
                    Get.toNamed('/transaction_log');
                  },
                ),
              ],
            ),

            // 5. Help & Support Section
            const SizedBox(height: 15),

            _buildSection(
              title: "Help & Security",
              responsive: responsive,
              children: [
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.person,
                  title: "Payout Methods",
                  subtitle: "FAQs, Contacts Support",
                  onTap: () {},
                ),
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.shield,
                  title: "Privacy Policy",
                  subtitle: "Manage data sharing & visibility",
                  onTap: () {},
                ),
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.shield,
                  title: "About The Apps",
                  subtitle: "vesion, Terms & Policy",
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 15),

            // 6. Account
            _buildSection(
              title: "Account",
              responsive: responsive,
              children: [
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.delete,
                  title: "Delete Account",
                  subtitle: "Delete your account permanently",
                  onTap: () {
                    Get.toNamed('/delete_account');
                  },
                ),
                SettingsTile(
                  responsive: responsive,
                  icon: Icons.logout,
                  title: "Logout",
                  subtitle: "Logout of your account",
                  onTap: () {
                    // Get.defaultDialog(
                    //   title: "Logout?",
                    //   middleText: "Are you sure you want to logout?",
                    //   textConfirm: "Yes, Logout",
                    //   textCancel: "Cancel",
                    //   confirmTextColor: Colors.white,
                    //   buttonColor: Colors.red,
                    //   onConfirm: () {
                    //     // Clear user session if any
                    //     Get.offAllNamed('/login'); // Send back to Login
                    //   },
                    // );
                    Get.dialog(
                      DeleteConfirmDialog(
                      title: "Logout?",
                      middleText: "Are you sure you want to logout?",
                      textConfirm: "Yes, Logout",
                      textCancel: "Cancel",
                      confirmTextColor: Colors.white,
                      buttonColor: Colors.red,
                        responsive: PhoneResponsive(context),
                        onConfirm: () {
                          // Clear user session if any
                          Get.offAllNamed('/login'); // Send back to Login
                        }, description: '',
                      ),
                      barrierDismissible: false,
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 25),
            CommonText(
              text: "AgrowBuddy",
              sizeType: TextSize.body,
              responsive: responsive,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
            CommonText(
              text: "V1.0.0",
              sizeType: TextSize.extraSmall,
              responsive: responsive,
              color: Colors.grey,
            ),
            const SizedBox(height: 100), // Bottom Navbar margin
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard(PhoneResponsive responsive) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: "Hindustan Vegetables",
                    sizeType: TextSize.body,
                    responsive: responsive,
                    fontWeight: FontWeight.bold,
                  ),
                  CommonText(
                    text: "+91 8888000222",
                    sizeType: TextSize.extraSmall,
                    responsive: responsive,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text(
                      "Free Plan",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Profile Completion", style: TextStyle(fontSize: 12)),
              Text("20%", style: TextStyle(fontSize: 12)),
            ],
          ),
          const SizedBox(height: 5),
          LinearProgressIndicator(
            value: 0.2,
            backgroundColor: Colors.grey.shade200,
            color: AppColors.primaryGreen,
            minHeight: 8,
            borderRadius: BorderRadius.circular(5),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionCard(PhoneResponsive responsive) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: "Subscription",
                sizeType: TextSize.body,
                responsive: responsive,
                fontWeight: FontWeight.bold,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "Active",
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ],
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              "Unlimited create order & more!",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              "Explore all subscription benefits",
              style: TextStyle(fontSize: 11),
            ),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
    required PhoneResponsive responsive,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: title,
            sizeType: TextSize.body,
            responsive: responsive,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}
