import 'package:flutter/material.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final bool isPassword;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final TextInputType? keyboardType; // Navin parameter
  final int maxLines; // Description sathi upyogi

  const CustomTextField({
    super.key,
    required this.hintText,
    this.isPassword = false,
    this.suffixIcon,
    this.controller,
    this.keyboardType, // Input type set karnyathi
    this.maxLines = 1, // Default 1 line
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType, // Ithe input type lagel
        maxLines: maxLines,
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: InputBorder.none,
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}


// class CustomTextField extends StatelessWidget {
//   final String hintText;
//   final bool isPassword;
//   final Widget? suffixIcon;
//   final TextEditingController? controller;

//   const CustomTextField({
//     super.key,
//     required this.hintText,
//     this.isPassword = false,
//     this.suffixIcon,
//     this.controller,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppColors.borderGrey),
//       ),
//       child: TextField(
//         controller: controller,
//         obscureText: isPassword,
//         style: const TextStyle(color: AppColors.textPrimary),
//         decoration: InputDecoration(
//           hintText: hintText,
//           hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
//           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//           border: InputBorder.none,
//           suffixIcon: suffixIcon,
//         ),
//       ),
//     );
//   }
// }