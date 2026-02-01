import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import '../../Utils/phoneResponsive.dart';

class OverviewSummaryCard extends StatelessWidget {
  final String totalOrders;
  final String totalSales;

  const OverviewSummaryCard({
    super.key,
    required this.totalOrders,
    required this.totalSales,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = PhoneResponsive(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen, // Light green background
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.surface, width: 1),
      ),
      child: Row(
        children: [
          // --- Total Orders Section ---
          Expanded(
            child: _buildItem(
              "Total Orders", 
              totalOrders, 
              Icons.shopping_bag_outlined, 
              responsive
            ),
          ),

          // --- Vertical Divider ---
          Container(
            height: 50,
            width: 1,
            color: AppColors.surface,
          ),

          // --- Total Sales Section ---
          Expanded(
            child: _buildItem(
              "Total Sales", 
              "₹ $totalSales", 
              Icons.trending_up_rounded, 
              responsive
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(String title, String value, IconData icon, PhoneResponsive responsive) {
    return Column(
      children: [
        Icon(icon, color: AppColors.surface, size: 28),
        const SizedBox(height: 8),
        CommonText(
          text: value,
          sizeType: TextSize.header,
          responsive: responsive,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        CommonText(
          text: title,
          sizeType: TextSize.caption,
          responsive: responsive,
          color: AppColors.surface,
        ),
      ],
    );
  }
}