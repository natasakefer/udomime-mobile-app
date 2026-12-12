import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../consts/app_colors.dart';

class TitelesTextWidget extends StatelessWidget {
  const TitelesTextWidget(
    this.text, {
    super.key,
    this.fontSize = 25,
    this.fontWeight = FontWeight.w700,
    this.color = AppColors.ink,
    this.maxLines,
    this.overflow,
  });
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final int? maxLines;
  final TextOverflow? overflow;
  @override
  Widget build(BuildContext context) => Text(
    text,
    maxLines: maxLines,
    overflow: overflow,
    style: GoogleFonts.fraunces(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: 1.15,
    ),
  );
}
