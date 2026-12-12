import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../consts/app_colors.dart';
import '../consts/app_constants.dart';
import '../providers/pet_ads_provider.dart';
import '../widgets/pet_ad_card_widget.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/titles_text.dart';
import 'pet_details_screen.dart';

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
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.cardWhite,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.ink,
                            offset: Offset(3, 3),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: ads.setSearch,
                        decoration: InputDecoration(
                          hintText: 'Pretraži po imenu, vrsti ili lokaciji',
                          prefixIcon: const Icon(
                            Icons.search,
                            color: AppColors.ink,
                          ),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  onPressed: () {
                                    _searchController.clear();
                                    ads.setSearch('');
                                  },
                                  icon: const Icon(
                                    Icons.close,
                                    color: AppColors.ink,
                                  ),
                                )
                              : null,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _FilterDropdown(
                            label: 'Vrsta',
                            value: ads.species,
                            items: AppConstants.species,
                            fillColor: AppColors.surfaceGreenSoft,
                            onChanged: ads.setSpecies,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _FilterDropdown(
                            label: 'Pol',
                            value: ads.gender,
                            items: AppConstants.genders,
                            fillColor: AppColors.surfacePeachSoft,
                            onChanged: ads.setGender,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _FilterDropdown(
                            label: 'Uzrast',
                            value: ads.age,
                            items: AppConstants.ages,
                            fillColor: AppColors.surfacePeachSoft,
                            onChanged: ads.setAge,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _FilterDropdown(
                            label: 'Lokacija',
                            value: ads.location,
                            items: AppConstants.locations,
                            fillColor: AppColors.surfaceGreenSoft,
                            onChanged: ads.setLocation,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => ads.setUrgentOnly(!ads.urgentOnly),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                color: ads.urgentOnly
                                    ? AppColors.orangeAccent
                                    : AppColors.cardWhite,
                                borderRadius: BorderRadius.circular(14),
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
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    ads.urgentOnly
                                        ? Icons.check_circle
                                        : Icons.priority_high_rounded,
                                    size: 18,
                                    color: ads.urgentOnly
                                        ? Colors.white
                                        : AppColors.orangeAccent,
                                  ),
                                  const SizedBox(width: 6),
                                  SubtitleTextWidget(
                                    'Hitno udomljavanje',
                                    fontSize: 13,
                                    color: ads.urgentOnly
                                        ? Colors.white
                                        : AppColors.ink,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Material(
                          color: AppColors.surfaceMint,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: const BorderSide(
                              color: AppColors.ink,
                              width: 2.2,
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              ads.resetFilters();
                              _searchController.clear();
                            },
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              child: SubtitleTextWidget(
                                'Poništi',
                                fontSize: 13,
                                color: AppColors.ink,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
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

class _FilterDropdown extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.fillColor,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final List<String> items;
  final Color fillColor;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: value != null ? AppColors.surfaceMint : fillColor,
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
        hint: SubtitleTextWidget(
          label,
          fontSize: 13,
          color: AppColors.ink,
          fontWeight: FontWeight.w700,
        ),
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          size: 22,
          color: AppColors.ink,
        ),
        borderRadius: BorderRadius.circular(16),
        items: items
            .map(
              (item) => DropdownMenuItem(
                value: item,
                child: SubtitleTextWidget(
                  item,
                  fontSize: 13,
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
