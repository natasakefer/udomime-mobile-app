import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/widgets/subtitle_text.dart';

class AddPetLocationPicker extends StatelessWidget {
  const AddPetLocationPicker({
    super.key,
    required this.mapController,
    required this.selectedLatLng,
    required this.onPointSelected,
  });

  final MapController mapController;
  final LatLng selectedLatLng;
  final ValueChanged<LatLng> onPointSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SubtitleTextWidget(
              'Izaberi tačku na mapi (dodirni mapu)',
              fontSize: 12,
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
            ),
            SubtitleTextWidget(
              '${selectedLatLng.latitude.toStringAsFixed(4)}, ${selectedLatLng.longitude.toStringAsFixed(4)}',
              fontSize: 11,
              color: AppColors.forestGreen,
              fontWeight: FontWeight.w700,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 190,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.surfaceGreenSoft,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.ink, width: 2.2),
            boxShadow: const [
              BoxShadow(
                color: AppColors.ink,
                offset: Offset(3, 3),
                blurRadius: 0,
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: FlutterMap(
            mapController: mapController,
            options: MapOptions(
              initialCenter: selectedLatLng,
              initialZoom: 12.5,
              onTap: (_, point) {
                onPointSelected(point);
                mapController.move(point, mapController.camera.zoom);
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.udomime.app',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: selectedLatLng,
                    width: 44,
                    height: 44,
                    child: Container(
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
                            offset: Offset(2, 2),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.pets,
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
