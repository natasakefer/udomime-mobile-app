import 'package:flutter/material.dart';

import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/consts/app_constants.dart';
import 'package:udomime/providers/pet_ads_provider.dart';
import 'package:udomime/widgets/subtitle_text.dart';
import 'package:udomime/widgets/home/home_filter_dropdown.dart';

class HomeFiltersSection extends StatelessWidget {
  const HomeFiltersSection({
    super.key,
    required this.ads,
    required this.searchController,
  });

  final PetAdsProvider ads;
  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
            controller: searchController,
            onChanged: ads.setSearch,
            decoration: InputDecoration(
              hintText: 'Pretraži po imenu, vrsti ili lokaciji',
              prefixIcon: const Icon(
                Icons.search,
                color: AppColors.ink,
              ),
              suffixIcon: searchController.text.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        searchController.clear();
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
              child: HomeFilterDropdown(
                label: 'Vrsta',
                value: ads.species,
                items: AppConstants.species,
                fillColor: AppColors.surfaceGreenSoft,
                onChanged: ads.setSpecies,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: HomeFilterDropdown(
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
              child: HomeFilterDropdown(
                label: 'Uzrast',
                value: ads.age,
                items: AppConstants.ages,
                fillColor: AppColors.surfacePeachSoft,
                onChanged: ads.setAge,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: HomeFilterDropdown(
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
                        color: ads.urgentOnly ? Colors.white : AppColors.ink,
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
                  searchController.clear();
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
      ],
    );
  }
}
