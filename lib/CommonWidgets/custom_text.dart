import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class CommonText extends StatelessWidget {
  final String text;
  final TextSize sizeType;
  final PhoneResponsive responsive;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? height;
  final TextDecoration? decoration;

  const CommonText({
    super.key,
    required this.text,
    required this.responsive,
    this.sizeType = TextSize.body,
    this.color,
    this.fontWeight,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.height,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    double getFontSize() {
      switch (sizeType) {
        case TextSize.extraSmall:
          return 10.0;
        case TextSize.caption:
          return 12.0;
        case TextSize.body:
          return 14.0;
        case TextSize.subHeader:
          return 16.0;
        case TextSize.header:
          return 18.0;
      }
    }

    return Text(
      text,
      textAlign: textAlign,
      overflow: overflow ?? TextOverflow.ellipsis,
      maxLines: maxLines,
      style: GoogleFonts.poppins(
        color: color ?? AppColors.textPrimary,
        fontSize: responsive.sp(getFontSize()),
        fontWeight: fontWeight ??
            (sizeType == TextSize.header
                ? FontWeight.bold
                : FontWeight.normal),
        height: height,
        decoration: decoration,
      ),
    );
  }
}
