import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/consts/app_constants.dart';
import 'package:udomime/providers/pet_ads_provider.dart';
import 'package:udomime/widgets/home/home_filters_section.dart';
import 'package:udomime/widgets/pet_ad_card_widget.dart';
import 'package:udomime/widgets/subtitle_text.dart';
import 'package:udomime/widgets/titles_text.dart';
import 'package:udomime/screens/pet_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = '/home';
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetails(String id) =>
      Navigator.pushNamed(context, PetDetailsScreen.routeName, arguments: id);

  @override
  Widget build(BuildContext context) {
    final ads = context.watch<PetAdsProvider>();
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMint,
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
                      child: Row(
                        children: [
                          const Expanded(
                            child: TitelesTextWidget(
                              AppConstants.appName,
                              fontSize: 28,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppColors.orangeAccent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.ink,
                                width: 2.2,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppColors.ink,
                                  offset: Offset(2.5, 2.5),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: const Icon(Icons.pets, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    HomeFiltersSection(
                      ads: ads,
                      searchController: _searchController,
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        const Expanded(
                          child: TitelesTextWidget(
                            'Oglasi za udomljavanje',
                            fontSize: 21,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfacePeachSoft,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.ink,
                              width: 1.8,
                            ),
                          ),
                          child: SubtitleTextWidget(
                            '${ads.filteredAds.length} oglasa',
                            fontSize: 12,
                            color: AppColors.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (ads.filteredAds.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Text(
                      'Nema oglasa koji odgovaraju izabranim filterima.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final pet = ads.filteredAds[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: PetAdCardWidget(
                        pet: pet,
                        onTap: () => _openDetails(pet.id),
                      ),
                    );
                  }, childCount: ads.filteredAds.length),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
