import 'package:flutter/material.dart';

import '../consts/app_colors.dart';
import '../models/pet_ad_model.dart';
import '../screens/pet_details_screen.dart';
import 'profile_card.dart';
import 'subtitle_text.dart';
import 'titles_text.dart';

class ProfilePetTile extends StatelessWidget {
  const ProfilePetTile({
    super.key,
    required this.pet,
    this.trailing,
    this.wrappedInCard = true,
  });

  final PetAdModel pet;
  final Widget? trailing;
  final bool wrappedInCard;

  @override
  Widget build(BuildContext context) {
    final content = InkWell(
      onTap: () => Navigator.pushNamed(
        context,
        PetDetailsScreen.routeName,
        arguments: pet.id,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              pet.imageUrl,
              width: 52,
              height: 52,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 52,
                height: 52,
                color: AppColors.surfaceMint,
                child: const Icon(Icons.pets),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitelesTextWidget(pet.name, fontSize: 17),
                SubtitleTextWidget(
                  '${pet.species} · ${pet.location}',
                  fontSize: 12,
                  color: AppColors.forestGreen,
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
          ),
          trailing ?? const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );

    if (!wrappedInCard) return content;

    return ProfileCard(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      shadowOffset: 2.5,
      child: content,
    );
  }
}
