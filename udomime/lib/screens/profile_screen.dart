import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../consts/app_colors.dart';
import '../providers/auth_provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/profile_action_button.dart';
import '../widgets/profile_card.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/titles_text.dart';
import 'profile/admin_profile_view.dart';
import 'profile/guest_profile_view.dart';
import 'profile/user_profile_view.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  static const routeName = '/profile';

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final badgeColor = auth.isAdmin
        ? AppColors.orangeAccent
        : auth.isLoggedIn
            ? AppColors.primaryGreen
            : AppColors.surfacePeachSoft;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
          children: [
            ProfileCard(
              color: AppColors.surfaceMint,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              child: Row(
                children: [
                  const Expanded(
                    child: TitelesTextWidget('Moj profil', fontSize: 25),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.ink, width: 1.8),
                    ),
                    child: SubtitleTextWidget(
                      auth.roleLabel,
                      fontSize: 12,
                      color: auth.isLoggedIn ? Colors.white : AppColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (!auth.isLoggedIn)
              const GuestProfileView()
            else if (auth.isAdmin) ...[
              const AdminProfileView(),
              const SizedBox(height: 20),
              const _LogoutButton(),
            ] else ...[
              const UserProfileView(),
              const SizedBox(height: 20),
              const _LogoutButton(),
            ],
          ],
        ),
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton();

  @override
  Widget build(BuildContext context) {
    return ProfileActionButton(
      label: 'Odjavi se',
      color: AppColors.surfacePeachSoft,
      textColor: AppColors.ink,
      onTap: () {
        context.read<FavoritesProvider>().clearFavorites();
        context.read<AuthProvider>().logout();
      },
    );
  }
}
