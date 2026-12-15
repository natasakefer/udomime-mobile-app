import 'package:flutter/material.dart';
import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/widgets/subtitle_text.dart';

class PetStatusBadge extends StatelessWidget {
  const PetStatusBadge({
    super.key,
    required this.label,
    required this.active,
  });

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: active ? AppColors.surfaceMint : AppColors.surfacePeachSoft,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.ink, width: 1.8),
        ),
        child: SubtitleTextWidget(
          label,
          fontSize: 12,
          color: active ? AppColors.forestGreen : AppColors.inkMuted,
          fontWeight: FontWeight.w700,
        ),
      );
}
