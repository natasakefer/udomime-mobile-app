import 'package:flutter/material.dart';

import '../../consts/app_colors.dart';
import '../../models/pet_ad_model.dart';
import '../subtitle_text.dart';
import '../titles_text.dart';
import 'pet_info_chip.dart';

class PetHeaderCard extends StatelessWidget {
  const PetHeaderCard({super.key, required this.pet});

  final PetAdModel pet;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceGreenSoft,
        borderRadius: BorderRadius.circular(22),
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TitelesTextWidget(pet.name, fontSize: 32),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  if (pet.status == 'Udomljen')
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.ink,
                          width: 2,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.ink,
                            offset: Offset(2, 2),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: const SubtitleTextWidget(
                        'Udomljen',
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  if (pet.isUrgent)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.orangeAccent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.ink,
                          width: 2,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.ink,
                            offset: Offset(2, 2),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: const SubtitleTextWidget(
                        'Hitno',
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              PetInfoChip(
                label: pet.species,
                bgColor: AppColors.surfacePeachSoft,
              ),
              PetInfoChip(
                label: pet.gender,
                bgColor: AppColors.cardWhite,
              ),
              PetInfoChip(
                label: pet.age,
                bgColor: AppColors.surfaceMint,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: AppColors.primaryGreen,
                size: 20,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: SubtitleTextWidget(
                  pet.location,
                  color: AppColors.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
