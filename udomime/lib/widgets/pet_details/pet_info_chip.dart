import 'package:flutter/material.dart';
import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/widgets/subtitle_text.dart';


class PetInfoChip extends StatelessWidget {
  const PetInfoChip({
    super.key,
    required this.label,
    required this.bgColor,
  });

  final String label;
  final Color bgColor;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.ink, width: 1.8),
        ),
        child: SubtitleTextWidget(
          label,
          fontSize: 12,
          color: AppColors.ink,
          fontWeight: FontWeight.w700,
        ),
      );
}
