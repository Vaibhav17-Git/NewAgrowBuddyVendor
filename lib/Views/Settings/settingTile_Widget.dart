import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import '../../Utils/phoneResponsive.dart';

class SettingsTile extends StatelessWidget {
  final PhoneResponsive responsive;
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final Color? iconBgColor;

  const SettingsTile({
    super.key,
    required this.responsive,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
    this.iconBgColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconBgColor ?? Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.black87, size: 22),
      ),
      title: CommonText(
        text: title, 
        sizeType: TextSize.body, 
        responsive: responsive, 
        fontWeight: FontWeight.w500
      ),
      subtitle: subtitle != null 
          ? CommonText(
              text: subtitle!, 
              sizeType: TextSize.extraSmall, 
              responsive: responsive, 
              color: Colors.grey
            )
          : null,
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
    );
  }
}