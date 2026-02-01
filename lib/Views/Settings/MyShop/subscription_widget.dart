import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/Controllers/Settings/shop_controller.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/Controllers/Settings/shop_controller.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class SubscriptionWidget extends StatelessWidget {
  final MyShopController controller;
  final PhoneResponsive responsive;

  const SubscriptionWidget({
    super.key,
    required this.controller,
    required this.responsive,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Column(
        children: [
          // Header section jashe images madhe aahe
          _buildHeader("Subscription Details", "Explore plans fit for your business", Icons.stars_rounded, Colors.red),
          const SizedBox(height: 25),

          // Cards call kartaana overflow-safe logic vapre aahe
          _buildPlanCard(
            title: "DAILY",
            price: "29",
            period: "Per Day",
            subtitle: "Perfect for new vendors.",
            color: Colors.blue,
            features: ["Instant Access", "Basic Support", "Daily Reports"],
          ),
          const SizedBox(height: 15),

          _buildPlanCard(
            title: "WEEKLY",
            price: "149",
            period: "Per Week",
            subtitle: "Grow your business steadily.",
            color: Colors.green,
            isRecommended: true,
            features: ["Weekly Analytics", "Priority Support", "Product Uploads"],
          ),
          const SizedBox(height: 15),

          _buildPlanCard(
            title: "MONTHLY",
            price: "499",
            period: "Per Month",
            subtitle: "Best value for scaling up.",
            color: Colors.orange,
            features: ["Advanced Analytics", "24/7 Premium Support", "Unlimited Uploads"],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required String title,
    required String price,
    required String period,
    required String subtitle,
    required Color color,
    required List<String> features,
    bool isRecommended = false,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Row
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
                if (isRecommended)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
                    child: const Text("RECOMMENDED", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left side: Price and Action
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap( // Wrap mule text khali shift hoil pan overflow honar nahi
                        crossAxisAlignment: WrapCrossAlignment.end,
                        children: [
                          Text("₹$price", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4, left: 4),
                            child: Text("| $period", style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                      const SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color.withOpacity(0.8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                        child: const Text("Choose Plan", style: TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                    ],
                  ),
                ),
                
                // Right side: Features (Flexible vaprun overflow kadvlay)
                Expanded(
                  flex: 6,
                  child: Column(
                    children: features.map((f) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_outline_rounded, color: color, size: 16),
                          const SizedBox(width: 8),
                          Expanded( // Text kitihi motha asla tari overflow honar nahi
                            child: Text(f, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500)),
                          ),
                        ],
                      ),
                    )).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String title, String sub, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(text: title, sizeType: TextSize.body, responsive: responsive, fontWeight: FontWeight.bold),
              CommonText(text: sub, sizeType: TextSize.extraSmall, responsive: responsive, color: Colors.grey),
            ],
          ),
        )
      ],
    );
  }
}