import 'package:flutter/material.dart';

import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/widgets/subtitle_text.dart';

class FormSelectBox extends StatelessWidget {
  const FormSelectBox({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.fillColor,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final Color fillColor;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.ink, width: 2.2),
        boxShadow: const [
          BoxShadow(
            color: AppColors.ink,
            offset: Offset(2.5, 2.5),
            blurRadius: 0,
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          dropdownColor: AppColors.cardWhite,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.ink,
          ),
          items: items
              .map(
                (item) => DropdownMenuItem(
                  value: item,
                  child: SubtitleTextWidget(
                    '$label: $item',
                    fontSize: 12,
                    color: AppColors.ink,
                    fontWeight: FontWeight.w700,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
