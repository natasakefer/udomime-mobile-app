import 'package:flutter/material.dart';

import '../consts/app_colors.dart';
import 'subtitle_text.dart';

class ProfileActionButton extends StatelessWidget {
  const ProfileActionButton({
    super.key,
    required this.label,
    required this.color,
    required this.textColor,
    required this.onTap,
  });

  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.ink, width: 2.2),
          boxShadow: const [
            BoxShadow(color: AppColors.ink, offset: Offset(3, 3), blurRadius: 0),
          ],
        ),
        child: SubtitleTextWidget(
          label,
          fontSize: 13.5,
          color: textColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
