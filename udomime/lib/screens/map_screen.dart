import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/consts/app_constants.dart';
import 'package:udomime/models/pet_ad_model.dart';
import 'package:udomime/providers/pet_ads_provider.dart';
import 'package:udomime/widgets/map/map_filter_chip.dart';
import 'package:udomime/widgets/map/pet_map_marker.dart';
import 'package:udomime/widgets/map/selected_pet_map_card.dart';
import 'package:udomime/widgets/subtitle_text.dart';
import 'package:udomime/widgets/titles_text.dart';
import 'package:udomime/screens/pet_details_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});
  static const routeName = '/map';

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();

  String _selectedSpecies = 'Sve';
  bool _onlyUrgent = false;
  String? _selectedPetId;
  String? _lastCenteredPetId;

  static const LatLng _defaultCenter = LatLng(45.2517, 19.8369); // Novi Sad

  List<PetAdModel> _filterPets(List<PetAdModel> allPets) {
    return allPets.where((pet) {
      final speciesOk =
          _selectedSpecies == 'Sve' || pet.species == _selectedSpecies;
      final urgentOk = !_onlyUrgent || pet.isUrgent;
      return speciesOk && urgentOk;
    }).toList();
  }

  PetAdModel? _resolveSelectedPet(List<PetAdModel> pets) {
    if (pets.isEmpty) return null;
    for (final pet in pets) {
      if (pet.id == _selectedPetId) return pet;
    }
    return pets.first;
  }

  void _focusPet(PetAdModel pet, {double zoom = 13.5}) {
    setState(() {
      _selectedPetId = pet.id;
      _lastCenteredPetId = pet.id;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _mapController.move(LatLng(pet.latitude, pet.longitude), zoom);
    });
  }

  void _openPetDetails(PetAdModel pet) {
    Navigator.pushNamed(
      context,
      PetDetailsScreen.routeName,
      arguments: pet.id,
    );
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allPets = context.watch<PetAdsProvider>().ads;
    final visiblePets = _filterPets(allPets);
    final selectedPet = _resolveSelectedPet(visiblePets);

    if (selectedPet != null && _lastCenteredPetId != selectedPet.id) {
      _lastCenteredPetId = selectedPet.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _mapController.move(
          LatLng(selectedPet.latitude, selectedPet.longitude),
          13.0,
        );
      });
    }

    final speciesOptions = ['Sve', ...AppConstants.species];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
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
                      child: TitelesTextWidget('Mapa oglasa', fontSize: 25),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfacePeachSoft,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.ink, width: 1.8),
                      ),
                      child: SubtitleTextWidget(
                        '${visiblePets.length}',
                        fontSize: 12,
                        color: AppColors.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: speciesOptions.length + 1,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    if (index == speciesOptions.length) {
                      return MapFilterChip(
                        label: 'Hitno',
                        selected: _onlyUrgent,
                        activeColor: AppColors.orangeAccent,
                        onTap: () => setState(() {
                          _onlyUrgent = !_onlyUrgent;
                          _lastCenteredPetId = null;
                        }),
                      );
                    }
                    final option = speciesOptions[index];
                    return MapFilterChip(
                      label: option,
                      selected: _selectedSpecies == option,
                      activeColor: AppColors.primaryGreen,
                      onTap: () => setState(() {
                        _selectedSpecies = option;
                        _lastCenteredPetId = null;
                      }),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceGreenSoft,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.ink, width: 2.5),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.ink,
                        offset: Offset(4, 4),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: FlutterMap(
                    mapController: _mapController,
                    options: MapOptions(
                      initialCenter: selectedPet != null
                          ? LatLng(selectedPet.latitude, selectedPet.longitude)
                          : _defaultCenter,
                      initialZoom: 12.5,
                      minZoom: 4.0,
                      maxZoom: 18.0,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.udomime.app',
                      ),
                      MarkerLayer(
                        markers: visiblePets.map((pet) {
                          final isSelected = selectedPet?.id == pet.id;
                          return Marker(
                            point: LatLng(pet.latitude, pet.longitude),
                            width: 76,
                            height: 76,
                            child: PetMapMarker(
                              petName: pet.name,
                              isSelected: isSelected,
                              onTap: () => _focusPet(pet),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
              if (selectedPet != null) ...[
                const SizedBox(height: 12),
                SelectedPetMapCard(
                  pet: selectedPet,
                  onOpenDetails: () => _openPetDetails(selectedPet),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
