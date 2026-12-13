import 'package:flutter/material.dart';

import '../../consts/app_colors.dart';
import '../../widgets/profile_action_button.dart';
import '../../widgets/profile_card.dart';
import '../../widgets/subtitle_text.dart';
import '../../widgets/titles_text.dart';
import '../auth/login_screen.dart';
import '../auth/register_screen.dart';

class GuestProfileView extends StatelessWidget {
  const GuestProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: AppColors.surfacePeachSoft,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.ink, width: 2.2),
                ),
                child: const Icon(Icons.person_outline_rounded, size: 32),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TitelesTextWidget('Niste prijavljeni', fontSize: 21),
                    SizedBox(height: 4),
                    SubtitleTextWidget(
                      'Prijavite se ili napravite nalog za pristup profilu.',
                      fontSize: 12.5,
                      color: AppColors.inkMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: ProfileActionButton(
                  label: 'Prijavi se',
                  color: AppColors.primaryGreen,
                  textColor: Colors.white,
                  onTap: () =>
                      Navigator.pushNamed(context, LoginScreen.routeName),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ProfileActionButton(
                  label: 'Registruj se',
                  color: AppColors.orangeAccent,
                  textColor: Colors.white,
                  onTap: () =>
                      Navigator.pushNamed(context, RegisterScreen.routeName),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
