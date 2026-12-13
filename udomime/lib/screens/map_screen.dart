import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../consts/app_colors.dart';
import '../consts/app_constants.dart';
import '../models/pet_ad_model.dart';
import '../providers/pet_ads_provider.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/titles_text.dart';
import 'pet_details_screen.dart';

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
                      return _MapFilterChip(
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
                    return _MapFilterChip(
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
                            child: GestureDetector(
                              onTap: () => _focusPet(pet),
                              child: Transform.scale(
                                scale: isSelected ? 1.12 : 1.0,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      width: 48,
                                      height: 48,
                                      child: CustomPaint(
                                        painter: _PawPinPainter(
                                          fillColor: isSelected
                                              ? AppColors.orangeAccent
                                              : AppColors.primaryGreen,
                                          borderColor: AppColors.ink,
                                          padColor: AppColors.cardWhite,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 1.5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? AppColors.surfacePeachSoft
                                            : AppColors.cardWhite,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: AppColors.ink,
                                          width: 1.5,
                                        ),
                                      ),
                                      child: SubtitleTextWidget(
                                        pet.name,
                                        fontSize: 10,
                                        color: AppColors.ink,
                                        fontWeight: FontWeight.w700,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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
                _SelectedPetMapCard(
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

class _MapFilterChip extends StatelessWidget {
  const _MapFilterChip({
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color activeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? activeColor : AppColors.cardWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.ink, width: 2),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink,
              offset: Offset(selected ? 2.5 : 1.8, selected ? 2.5 : 1.8),
              blurRadius: 0,
            ),
          ],
        ),
        child: SubtitleTextWidget(
          label,
          fontSize: 12,
          color: selected ? Colors.white : AppColors.ink,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SelectedPetMapCard extends StatelessWidget {
  const _SelectedPetMapCard({
    required this.pet,
    required this.onOpenDetails,
  });

  final PetAdModel pet;
  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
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
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              color: AppColors.surfaceMint,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.ink, width: 2),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.network(
              pet.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Center(
                child: Icon(Icons.pets, color: AppColors.forestGreen),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TitelesTextWidget(
                        pet.name,
                        fontSize: 19,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (pet.isUrgent)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfacePeachSoft,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.ink,
                            width: 1.5,
                          ),
                        ),
                        child: const SubtitleTextWidget(
                          'Hitno',
                          fontSize: 10,
                          color: AppColors.ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                SubtitleTextWidget(
                  '${pet.species} · ${pet.age}',
                  fontSize: 12,
                  color: AppColors.ink,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 2),
                SubtitleTextWidget(
                  pet.location,
                  fontSize: 12,
                  color: AppColors.forestGreen,
                  fontWeight: FontWeight.w700,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            decoration: BoxDecoration(
              color: AppColors.orangeAccent,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.ink, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.ink,
                  offset: Offset(2.5, 2.5),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: onOpenDetails,
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  child: SubtitleTextWidget(
                    'Detalji',
                    fontSize: 13,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PawPinPainter extends CustomPainter {
  const _PawPinPainter({
    required this.fillColor,
    required this.borderColor,
    required this.padColor,
  });

  final Color fillColor;
  final Color borderColor;
  final Color padColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final badgeCenter = Offset(w * 0.5, h * 0.52);
    final badgeRadius = w * 0.38;

    canvas.drawCircle(
      badgeCenter + const Offset(2.5, 2.5),
      badgeRadius,
      Paint()..color = borderColor,
    );

    canvas.drawCircle(
      badgeCenter,
      badgeRadius,
      Paint()..color = fillColor,
    );

    canvas.drawCircle(
      badgeCenter,
      badgeRadius,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );

    final pawPaint = Paint()..color = padColor;
    final pawOutline = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final mainPadRect = Rect.fromCenter(
      center: Offset(w * 0.5, h * 0.58),
      width: w * 0.28,
      height: h * 0.21,
    );
    canvas.drawOval(mainPadRect, pawPaint);
    canvas.drawOval(mainPadRect, pawOutline);

    final toes = [
      Offset(w * 0.35, h * 0.43),
      Offset(w * 0.50, h * 0.38),
      Offset(w * 0.65, h * 0.43),
    ];

    for (final toe in toes) {
      canvas.drawCircle(toe, w * 0.075, pawPaint);
      canvas.drawCircle(toe, w * 0.075, pawOutline);
    }
  }

  @override
  bool shouldRepaint(covariant _PawPinPainter oldDelegate) {
    return oldDelegate.fillColor != fillColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.padColor != padColor;
  }
}
