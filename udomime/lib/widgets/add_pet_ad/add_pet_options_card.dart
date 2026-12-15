import 'package:flutter/material.dart';

import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/widgets/subtitle_text.dart';
import 'package:udomime/widgets/titles_text.dart';

class AddPetOptionsCard extends StatelessWidget {
  const AddPetOptionsCard({
    super.key,
    required this.isVaccinated,
    required this.isChipped,
    required this.isUrgent,
    required this.onVaccinatedChanged,
    required this.onChippedChanged,
    required this.onUrgentChanged,
  });

  final bool isVaccinated;
  final bool isChipped;
  final bool isUrgent;
  final ValueChanged<bool> onVaccinatedChanged;
  final ValueChanged<bool> onChippedChanged;
  final ValueChanged<bool> onUrgentChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceGreenSoft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.ink, width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: AppColors.ink,
            offset: Offset(3.5, 3.5),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TitelesTextWidget('Napomene i status', fontSize: 18),
          const SizedBox(height: 8),
          _ToggleOptionRow(
            label: 'Vakcinisan',
            value: isVaccinated,
            activeColor: AppColors.primaryGreen,
            onChanged: onVaccinatedChanged,
          ),
          _ToggleOptionRow(
            label: 'Čipovan',
            value: isChipped,
            activeColor: AppColors.primaryGreen,
            onChanged: onChippedChanged,
          ),
          _ToggleOptionRow(
            label: 'Hitno udomljavanje',
            value: isUrgent,
            activeColor: AppColors.orangeAccent,
            onChanged: onUrgentChanged,
          ),
        ],
      ),
    );
  }
}

class _ToggleOptionRow extends StatelessWidget {
  const _ToggleOptionRow({
    required this.label,
    required this.value,
    required this.activeColor,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final Color activeColor;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SubtitleTextWidget(
            label,
            fontSize: 14,
            color: AppColors.ink,
            fontWeight: FontWeight.w700,
          ),
          Switch.adaptive(
            value: value,
            activeThumbColor: activeColor,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
