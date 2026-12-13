import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../consts/app_colors.dart';
import '../consts/app_constants.dart';
import '../models/pet_ad_model.dart';
import '../providers/pet_ads_provider.dart';
import '../services/my_app_functions.dart';
import '../services/my_validators.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/titles_text.dart';

class AddPetAdScreen extends StatefulWidget {
  const AddPetAdScreen({
    super.key,
    this.advertiserName = 'Nataša Kefer',
    this.onAdSubmitted,
  });

  static const routeName = '/add-pet-ad';

  final String advertiserName;
  final VoidCallback? onAdSubmitted;

  @override
  State<AddPetAdScreen> createState() => _AddPetAdScreenState();
}

class _AddPetAdScreenState extends State<AddPetAdScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _descriptionController = TextEditingController();

  final MapController _locationMapController = MapController();
  LatLng _selectedLatLng = const LatLng(45.2517, 19.8369);
  String _species = AppConstants.species.first;
  String _gender = AppConstants.genders.first;
  String _age = AppConstants.ages.first;
  bool _isUrgent = false;
  bool _isVaccinated = true;
  bool _isChipped = false;
  XFile? _pickedImage;

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    _locationMapController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final file = await MyAppFunctions.chooseImage(context);
    if (file != null && mounted) {
      setState(() {
        _pickedImage = file;
      });
    }
  }

  void _submitAd() {
    final isValid = _formKey.currentState?.validate() ?? false;
    FocusScope.of(context).unfocus();
    if (!isValid) return;

    final customUrl = _imageUrlController.text.trim();
    final fallbackUrl = _species == 'Mačka'
        ? 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=1000&q=85'
        : 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=1000&q=85';

    final newAd = PetAdModel(
      id: 'pet-${DateTime.now().millisecondsSinceEpoch}',
      name: _nameController.text.trim(),
      species: _species,
      gender: _gender,
      age: _age,
      location: _locationController.text.trim(),
      isUrgent: _isUrgent,
      isVaccinated: _isVaccinated,
      isChipped: _isChipped,
      status: 'Na čekanju',
      advertiserName: widget.advertiserName,
      imageUrl: customUrl.isNotEmpty ? customUrl : fallbackUrl,
      description: _descriptionController.text.trim(),
      latitude: _selectedLatLng.latitude,
      longitude: _selectedLatLng.longitude,
    );

    context.read<PetAdsProvider>().addAd(newAd);

    _nameController.clear();
    _locationController.clear();
    _imageUrlController.clear();
    _descriptionController.clear();
    setState(() {
      _pickedImage = null;
      _isUrgent = false;
      _isVaccinated = true;
      _isChipped = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Oglas je sačuvan sa statusom: Na čekanju.'),
      ),
    );

    widget.onAdSubmitted?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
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
                      child: TitelesTextWidget('Novi oglas', fontSize: 26),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfacePeachSoft,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.ink, width: 1.8),
                      ),
                      child: const SubtitleTextWidget(
                        'Na čekanju',
                        fontSize: 12,
                        color: AppColors.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SubtitleTextWidget(
                      'Fotografija ljubimca',
                      fontSize: 13,
                      color: AppColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: _pickPhoto,
                      child: Container(
                        height: 165,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceGreenSoft,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.ink, width: 2),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: _pickedImage != null
                            ? Image.file(
                                File(_pickedImage!.path),
                                fit: BoxFit.cover,
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 46,
                                    height: 46,
                                    decoration: BoxDecoration(
                                      color: AppColors.orangeAccent,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.ink,
                                        width: 2,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.add_photo_alternate_outlined,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const SubtitleTextWidget(
                                    'Izaberi fotografiju iz galerije ili kamere',
                                    fontSize: 13,
                                    color: AppColors.ink,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _imageUrlController,
                      decoration: const InputDecoration(
                        hintText: 'ili unesi link fotografije (opciono)',
                        prefixIcon: Icon(Icons.link, color: AppColors.ink),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TitelesTextWidget('Osnovni podaci', fontSize: 19),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _nameController,
                      validator: (v) =>
                          MyValidators.requiredText(v, field: 'Ime ljubimca'),
                      decoration: const InputDecoration(
                        labelText: 'Ime ljubimca',
                        prefixIcon: Icon(Icons.pets, color: AppColors.ink),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _FormSelectBox(
                            label: 'Vrsta',
                            value: _species,
                            items: AppConstants.species,
                            fillColor: AppColors.surfaceGreenSoft,
                            onChanged: (val) =>
                                setState(() => _species = val ?? _species),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _FormSelectBox(
                            label: 'Pol',
                            value: _gender,
                            items: AppConstants.genders,
                            fillColor: AppColors.surfacePeachSoft,
                            onChanged: (val) =>
                                setState(() => _gender = val ?? _gender),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _FormSelectBox(
                            label: 'Uzrast',
                            value: _age,
                            items: AppConstants.ages,
                            fillColor: AppColors.surfacePeachSoft,
                            onChanged: (val) =>
                                setState(() => _age = val ?? _age),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _locationController,
                            validator: (v) =>
                                MyValidators.requiredText(v, field: 'Lokacija'),
                            decoration: const InputDecoration(
                              labelText: 'Lokacija',
                              hintText: 'npr. Liman, Novi Sad',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 3,
                      validator: (v) =>
                          MyValidators.requiredText(v, field: 'Opis'),
                      decoration: const InputDecoration(
                        labelText: 'Opis ljubimca',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 12),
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
                          '${_selectedLatLng.latitude.toStringAsFixed(4)}, ${_selectedLatLng.longitude.toStringAsFixed(4)}',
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
                        mapController: _locationMapController,
                        options: MapOptions(
                          initialCenter: _selectedLatLng,
                          initialZoom: 12.5,
                          onTap: (_, point) {
                            setState(() => _selectedLatLng = point);
                            _locationMapController.move(
                              point,
                              _locationMapController.camera.zoom,
                            );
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
                                point: _selectedLatLng,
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
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceGreenSoft,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TitelesTextWidget('Napomene i status', fontSize: 18),
                    const SizedBox(height: 8),
                    _ToggleOptionRow(
                      label: 'Vakcinisan',
                      value: _isVaccinated,
                      activeColor: AppColors.primaryGreen,
                      onChanged: (val) => setState(() => _isVaccinated = val),
                    ),
                    _ToggleOptionRow(
                      label: 'Čipovan',
                      value: _isChipped,
                      activeColor: AppColors.primaryGreen,
                      onChanged: (val) => setState(() => _isChipped = val),
                    ),
                    _ToggleOptionRow(
                      label: 'Hitno udomljavanje',
                      value: _isUrgent,
                      activeColor: AppColors.orangeAccent,
                      onChanged: (val) => setState(() => _isUrgent = val),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.ink, width: 2.5),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.ink,
                      offset: Offset(4, 4),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: _submitAd,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: SubtitleTextWidget(
                          'Objavi oglas',
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormSelectBox extends StatelessWidget {
  const _FormSelectBox({
    required this.label,
    required this.value,
    required this.items,
    required this.fillColor,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final Color fillColor;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: fillColor,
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
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.ink,
          ),
          items: items
              .map(
                (item) => DropdownMenuItem(
                  value: item,
                  child: SubtitleTextWidget(
                    '$label: $item',
                    fontSize: 12,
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
}

class _ToggleOptionRow extends StatelessWidget {
  const _ToggleOptionRow({
    required this.label,
    required this.value,
    required this.activeColor,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final Color activeColor;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SubtitleTextWidget(
            label,
            fontSize: 14,
            color: AppColors.ink,
            fontWeight: FontWeight.w700,
          ),
          Switch.adaptive(
            value: value,
            activeThumbColor: activeColor,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
