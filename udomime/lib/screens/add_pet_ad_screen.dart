import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/consts/app_constants.dart';
import 'package:udomime/models/pet_ad_model.dart';
import 'package:udomime/providers/pet_ads_provider.dart';
import 'package:udomime/services/my_app_functions.dart';
import 'package:udomime/services/my_validators.dart';
import 'package:udomime/widgets/add_pet_ad/add_pet_location_picker.dart';
import 'package:udomime/widgets/add_pet_ad/add_pet_options_card.dart';
import 'package:udomime/widgets/add_pet_ad/add_pet_photo_card.dart';
import 'package:udomime/widgets/add_pet_ad/form_select_box.dart';
import 'package:udomime/widgets/subtitle_text.dart';
import 'package:udomime/widgets/titles_text.dart';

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
              AddPetPhotoCard(
                pickedImage: _pickedImage,
                imageUrlController: _imageUrlController,
                onPickPhoto: _pickPhoto,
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
                          child: FormSelectBox(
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
                          child: FormSelectBox(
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
                          child: FormSelectBox(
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
                    AddPetLocationPicker(
                      mapController: _locationMapController,
                      selectedLatLng: _selectedLatLng,
                      onPointSelected: (point) =>
                          setState(() => _selectedLatLng = point),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              AddPetOptionsCard(
                isVaccinated: _isVaccinated,
                isChipped: _isChipped,
                isUrgent: _isUrgent,
                onVaccinatedChanged: (val) =>
                    setState(() => _isVaccinated = val),
                onChippedChanged: (val) => setState(() => _isChipped = val),
                onUrgentChanged: (val) => setState(() => _isUrgent = val),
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
