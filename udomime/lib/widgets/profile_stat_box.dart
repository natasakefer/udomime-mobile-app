import 'package:flutter/material.dart';

import '../consts/app_colors.dart';
import 'subtitle_text.dart';
import 'titles_text.dart';

class ProfileStatBox extends StatelessWidget {
  const ProfileStatBox({
    super.key,
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.ink, width: 1.8),
      ),
      child: Column(
        children: [
          TitelesTextWidget(value, fontSize: 20),
          SubtitleTextWidget(
            label,
            fontSize: 11,
            color: AppColors.ink,
            fontWeight: FontWeight.w700,
          ),
        ],
      ),
    );
  }
}
