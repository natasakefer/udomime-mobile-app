import 'package:flutter/material.dart';

import '../consts/app_colors.dart';
import 'subtitle_text.dart';

class ProfileSmallButton extends StatelessWidget {
  const ProfileSmallButton({
    super.key,
    required this.label,
    required this.color,
    required this.onTap,
    this.textColor = AppColors.ink,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.ink, width: 1.8),
          boxShadow: const [
            BoxShadow(color: AppColors.ink, offset: Offset(2, 2), blurRadius: 0),
          ],
        ),
        child: SubtitleTextWidget(
          label,
          fontSize: 11.5,
          color: textColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
