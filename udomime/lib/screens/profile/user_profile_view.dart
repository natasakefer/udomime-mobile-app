import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../consts/app_colors.dart';
import '../../models/pet_ad_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/pet_ads_provider.dart';
import '../../widgets/profile_card.dart';
import '../../widgets/profile_pet_tile.dart';
import '../../widgets/profile_small_button.dart';
import '../../widgets/profile_stat_box.dart';
import '../../widgets/subtitle_text.dart';
import '../../widgets/titles_text.dart';
import '../add_pet_ad_screen.dart';

class UserProfileView extends StatelessWidget {
  const UserProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final adsProvider = context.watch<PetAdsProvider>();
    final favoritesProvider = context.watch<FavoritesProvider>();

    final allAds = adsProvider.ads;
    final myAds = allAds
        .where(
          (p) =>
              p.advertiserName.trim().toLowerCase() ==
              auth.name.trim().toLowerCase(),
        )
        .toList();
    final favoriteAds = allAds
        .where((p) => favoritesProvider.isFavorite(p.id))
        .toList();
    final initial = auth.name.isNotEmpty ? auth.name[0].toUpperCase() : 'K';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileCard(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.ink, width: 2.2),
                    ),
                    child: TitelesTextWidget(
                      initial,
                      fontSize: 25,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitelesTextWidget(auth.name, fontSize: 20),
                        SubtitleTextWidget(
                          auth.email,
                          fontSize: 12.5,
                          color: AppColors.inkMuted,
                          fontWeight: FontWeight.w600,
                        ),
                        if (auth.location.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          SubtitleTextWidget(
                            'Lokacija: ${auth.location}',
                            fontSize: 12,
                            color: AppColors.forestGreen,
                            fontWeight: FontWeight.w700,
                          ),
                        ],
                        if (auth.phone.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          SubtitleTextWidget(
                            'Kontakt: ${auth.phone}',
                            fontSize: 12,
                            color: AppColors.forestGreen,
                            fontWeight: FontWeight.w700,
                          ),
                        ],
                      ],
                    ),
                  ),
                  ProfileSmallButton(
                    label: 'Izmeni profil',
                    color: AppColors.surfaceMint,
                    onTap: () => _showEditProfileDialog(context, auth),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: ProfileStatBox(
                      label: 'Moji oglasi',
                      value: '${myAds.length}',
                      color: AppColors.surfaceMint,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ProfileStatBox(
                      label: 'Sačuvani',
                      value: '${favoriteAds.length}',
                      color: AppColors.surfacePeachSoft,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const TitelesTextWidget('Moji oglasi', fontSize: 20),
            ProfileSmallButton(
              label: '+ Novi oglas',
              color: AppColors.primaryGreen,
              textColor: Colors.white,
              onTap: () =>
                  Navigator.pushNamed(context, AddPetAdScreen.routeName),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (myAds.isEmpty)
          const _InfoBanner('Još uvek nemate objavljenih oglasa.')
        else
          ...myAds.map(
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
                        label: 'Izmeni',
                        color: AppColors.surfaceMint,
                        onTap: () =>
                            _showEditAdDialog(context, adsProvider, pet),
                      ),
                      ProfileSmallButton(
                        label: 'Status: ${pet.status}',
                        color: pet.status == 'Dostupan'
                            ? AppColors.surfaceGreenSoft
                            : AppColors.surfacePeachSoft,
                        onTap: () {
                          final next = pet.status == 'Dostupan'
                              ? 'Udomljen'
                              : 'Dostupan';
                          adsProvider.updateAdStatus(pet.id, next);
                        },
                      ),
                      ProfileSmallButton(
                        label: 'Obriši',
                        color: Colors.red.shade100,
                        onTap: () =>
                            _confirmDeleteMyAd(context, adsProvider, pet),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        const TitelesTextWidget('Sačuvani ljubimci', fontSize: 20),
        const SizedBox(height: 8),
        if (favoriteAds.isEmpty)
          const _InfoBanner('Nemate sačuvanih ljubimaca.')
        else
          ...favoriteAds.map(
            (pet) => ProfilePetTile(
              pet: pet,
              trailing: IconButton(
                onPressed: () => favoritesProvider.toggleFavorite(pet.id),
                icon: const Icon(
                  Icons.favorite_rounded,
                  color: AppColors.orangeAccent,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _showEditProfileDialog(
    BuildContext context,
    AuthProvider auth,
  ) async {
    final result =await showDialog<Map<String, String>?>(
      context: context,
      builder: (ctx) => _EditProfileDialog(
        initialName: auth.name,
        initialLocation: auth.location,
        initialPhone: auth.phone,
      ),
    );

    if (result == null || !context.mounted) return;

    final newName = result['name']?.trim() ?? '';
    if (newName.isEmpty) return;

    FocusManager.instance.primaryFocus?.unfocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      auth.updateProfile(
        name: newName,
        location: result['location']?.trim() ?? '',
        phone: result['phone']?.trim() ?? '',
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Podaci na profilu su sačuvani.')),
      );
    });
  }

  Future<void> _showEditAdDialog(
    BuildContext context,
    PetAdsProvider provider,
    PetAdModel pet,
  ) async {
    final nameCtrl = TextEditingController(text: pet.name);
    final locationCtrl = TextEditingController(text: pet.location);
    final descCtrl = TextEditingController(text: pet.description);

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Izmeni oglas'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Ime ljubimca'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: locationCtrl,
                decoration: const InputDecoration(labelText: 'Lokacija'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Opis'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Otkaži'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Sačuvaj'),
          ),
        ],
      ),
    );

    if (saved == true) {
      final newName = nameCtrl.text.trim();
      final newLocation = locationCtrl.text.trim();
      final newDesc = descCtrl.text.trim();
      if (newName.isNotEmpty && newLocation.isNotEmpty) {
        provider.updateAd(
          id: pet.id,
          name: newName,
          location: newLocation,
          description: newDesc,
        );
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Oglas je ažuriran.')),
          );
        }
      }
    }

    nameCtrl.dispose();
    locationCtrl.dispose();
    descCtrl.dispose();
  }

  Future<void> _confirmDeleteMyAd(
    BuildContext context,
    PetAdsProvider provider,
    PetAdModel pet,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Obriši oglas?'),
        content: Text(
          'Da li ste sigurni da želite da obrišete oglas "${pet.name}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Otkaži'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.orangeAccent,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Obriši'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      provider.deleteAd(pet.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Oglas "${pet.name}" je obrisan.')),
      );
    }
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return ProfileCard(
      color: AppColors.surfaceGreenSoft,
      padding: const EdgeInsets.all(14),
      shadowOffset: 2,
      child: SubtitleTextWidget(
        text,
        fontSize: 12.5,
        color: AppColors.ink,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog({
    required this.initialName,
    required this.initialLocation,
    required this.initialPhone,
  });

  final String initialName;
  final String initialLocation;
  final String initialPhone;

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _phoneCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.initialName);
    _locationCtrl = TextEditingController(text: widget.initialLocation);
    _phoneCtrl = TextEditingController(text: widget.initialPhone);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _locationCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Izmeni profil'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Ime i prezime'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _locationCtrl,
              decoration: const InputDecoration(
                labelText: 'Lokacija',
                hintText: 'npr. Novi Sad',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Kontakt (telefon)',
                hintText: 'npr. 06x xxx xxxx',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Otkaži'),
        ),
        FilledButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
            Navigator.pop(context, {
              'name': _nameCtrl.text,
              'location': _locationCtrl.text,
              'phone': _phoneCtrl.text,
            });
          },
          child: const Text('Sačuvaj'),
        ),
      ],
    );
  }
}
