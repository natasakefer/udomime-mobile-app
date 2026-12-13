import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../consts/app_colors.dart';
import '../../providers/ad_reports_provider.dart';
import '../../providers/pet_ads_provider.dart';
import '../../widgets/profile_card.dart';
import '../../widgets/profile_pet_tile.dart';
import '../../widgets/profile_small_button.dart';
import '../../widgets/profile_stat_box.dart';
import '../../widgets/subtitle_text.dart';
import '../../widgets/titles_text.dart';

class AdminProfileView extends StatelessWidget {
  const AdminProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final adsProvider = context.watch<PetAdsProvider>();
    final reportsProvider = context.watch<AdReportsProvider>();
    final allAds = adsProvider.ads;
    final reports = reportsProvider.reports;
    final pendingAds = allAds.where((p) => p.status == 'Na čekanju').toList();
    final available = allAds.where((p) => p.status == 'Dostupan').length;
    final urgent = allAds.where((p) => p.isUrgent).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileCard(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.admin_panel_settings_rounded,
                    size: 32,
                    color: AppColors.orangeAccent,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: TitelesTextWidget('Admin moderacija', fontSize: 21),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: ProfileStatBox(
                      label: 'Ukupno',
                      value: '${allAds.length}',
                      color: AppColors.surfaceMint,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ProfileStatBox(
                      label: 'Na čekanju',
                      value: '${pendingAds.length}',
                      color: AppColors.surfacePeachSoft,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ProfileStatBox(
                      label: 'Dostupni',
                      value: '$available',
                      color: AppColors.surfaceGreenSoft,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ProfileStatBox(
                      label: 'Prijave',
                      value: '${reports.length}',
                      color: AppColors.surfacePeachSoft,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ProfileStatBox(
                      label: 'Hitno',
                      value: '$urgent',
                      color: AppColors.surfacePeachSoft,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (reports.isNotEmpty) ...[
          const SizedBox(height: 16),
          const TitelesTextWidget('Prijave oglasa', fontSize: 20),
          const SizedBox(height: 8),
          ...reports.map(
            (report) => ProfileCard(
              color: AppColors.surfacePeachSoft,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              shadowOffset: 2.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitelesTextWidget(
                    'Oglas: ${report.adName}',
                    fontSize: 16,
                  ),
                  const SizedBox(height: 4),
                  SubtitleTextWidget(
                    'Oglašivač: ${report.advertiserName} · Prijavio: ${report.reporterName}',
                    fontSize: 12,
                    color: AppColors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 4),
                  SubtitleTextWidget(
                    'Razlog: ${report.reason}',
                    fontSize: 12.5,
                    color: AppColors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                  if (report.comment.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    SubtitleTextWidget(
                      'Komentar: ${report.comment}',
                      fontSize: 12,
                      color: AppColors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      ProfileSmallButton(
                        label: 'Ukloni oglas',
                        color: Colors.red.shade100,
                        onTap: () {
                          adsProvider.deleteAd(report.adId);
                          reportsProvider.removeReportsForAd(report.adId);
                        },
                      ),
                      ProfileSmallButton(
                        label: 'Odbaci prijavu',
                        color: AppColors.surfaceMint,
                        onTap: () => reportsProvider.dismissReport(report.id),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
        if (pendingAds.isNotEmpty) ...[
          const SizedBox(height: 16),
          const TitelesTextWidget('Čekaju odobrenje', fontSize: 20),
          const SizedBox(height: 8),
          ...pendingAds.map(
            (pet) => ProfileCard(
              color: AppColors.surfacePeachSoft,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              shadowOffset: 2.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfilePetTile(pet: pet, wrappedInCard: false),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      ProfileSmallButton(
                        label: 'Odobri',
                        color: AppColors.primaryGreen,
                        textColor: Colors.white,
                        onTap: () => adsProvider.approveAd(pet.id),
                      ),
                      ProfileSmallButton(
                        label: 'Odbij',
                        color: Colors.red.shade100,
                        onTap: () => adsProvider.rejectAd(pet.id),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        const TitelesTextWidget('Svi oglasi', fontSize: 20),
        const SizedBox(height: 8),
        ...allAds.map(
          (pet) => ProfileCard(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            shadowOffset: 2.5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfilePetTile(pet: pet, wrappedInCard: false),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    ProfileSmallButton(
                      label: 'Status: ${pet.status}',
                      color: AppColors.surfaceMint,
                      onTap: () => adsProvider.updateAdStatus(
                        pet.id,
                        pet.status == 'Dostupan' ? 'Udomljen' : 'Dostupan',
                      ),
                    ),
                    ProfileSmallButton(
                      label: pet.isUrgent ? 'Hitno: DA' : 'Hitno: NE',
                      color: pet.isUrgent
                          ? AppColors.orangeAccent
                          : AppColors.cardWhite,
                      textColor: pet.isUrgent ? Colors.white : AppColors.ink,
                      onTap: () => adsProvider.toggleAdUrgent(pet.id),
                    ),
                    ProfileSmallButton(
                      label: 'Obriši',
                      color: Colors.red.shade100,
                      onTap: () => adsProvider.deleteAd(pet.id),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
