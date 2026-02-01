import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import '../../Utils/phoneResponsive.dart';

class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final PhoneResponsive responsive;

  const CustomHomeAppBar({super.key, required this.responsive});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.gradientLight, // Tumcha banavlela light green color
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Row(
            children: [
              // 1. Profile Picture
              const CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.textPrimary,
                child: Icon(Icons.person, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 10),

              // 2. Text Section (Expanded mule overflow honar nahi)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonText(
                      text: "Good Morning",
                      sizeType: TextSize.caption,
                      responsive: responsive,
                      color: AppColors.textSecondary,
                    ),
                    CommonText(
                      text: "Hindustan Vegetables",
                      sizeType: TextSize.body,
                      responsive: responsive,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      overflow: TextOverflow.ellipsis, // Text jasta asel tar '...' karel
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // 3. Online Toggle (Sizedbox mule fixed width rahte)
              _buildOnlineToggle(),

              const SizedBox(width: 10),

              // 4. Notification Icon
              _buildNotificationIcon(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOnlineToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Online",
            style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 5),
          Container(
            width: 18,
            height: 18,
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationIcon() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary, size: 22),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(85);
}