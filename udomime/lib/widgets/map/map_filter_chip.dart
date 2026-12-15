import 'package:flutter/material.dart';
import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/widgets/subtitle_text.dart';

class MapFilterChip extends StatelessWidget {
  const MapFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color activeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? activeColor : AppColors.cardWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.ink, width: 2),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink,
              offset: Offset(selected ? 2.5 : 1.8, selected ? 2.5 : 1.8),
              blurRadius: 0,
            ),
          ],
        ),
        child: SubtitleTextWidget(
          label,
          fontSize: 12,
          color: selected ? Colors.white : AppColors.ink,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
