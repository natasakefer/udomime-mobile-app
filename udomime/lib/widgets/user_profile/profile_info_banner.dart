import 'package:flutter/material.dart';

import '../../consts/app_colors.dart';
import '../profile_card.dart';
import '../subtitle_text.dart';

class ProfileInfoBanner extends StatelessWidget {
  const ProfileInfoBanner(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return ProfileCard(
      color: AppColors.surfaceGreenSoft,
      padding: const EdgeInsets.all(14),
      shadowOffset: 2,
      child: SubtitleTextWidget(
        text,
        fontSize: 12.5,
        color: AppColors.ink,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
