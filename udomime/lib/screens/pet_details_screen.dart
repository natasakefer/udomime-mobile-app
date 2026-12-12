import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:udomime/providers/messages_provider.dart';
import 'package:udomime/screens/chat_conversation_screen.dart';

import '../consts/app_colors.dart';
import '../providers/pet_ads_provider.dart';
import '../widgets/favorite_button_widget.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/titles_text.dart';

class PetDetailsScreen extends StatelessWidget {
  const PetDetailsScreen({super.key});
  static const routeName = '/pet-details';

  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)?.settings.arguments as String?;
    final pet = id == null ? null : context.read<PetAdsProvider>().findById(id);

    if (pet == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Oglas nije pronađen.')),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 330,
            pinned: true,
            backgroundColor: AppColors.background,
            foregroundColor: AppColors.ink,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.ink, width: 2.2),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.ink,
                      offset: Offset(2, 2),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AppColors.ink, width: 2.5),
                  ),
                ),
                child: Image.network(
                  pet.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: AppColors.surfaceGreenSoft,
                    child: const Icon(
                      Icons.pets,
                      size: 72,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: FavoriteButtonWidget(petId: pet.id),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceGreenSoft,
                      borderRadius: BorderRadius.circular(22),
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
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TitelesTextWidget(pet.name, fontSize: 32),
                            ),
                            if (pet.isUrgent)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.orangeAccent,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: AppColors.ink,
                                    width: 2,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: AppColors.ink,
                                      offset: Offset(2, 2),
                                      blurRadius: 0,
                                    ),
                                  ],
                                ),
                                child: const SubtitleTextWidget(
                                  'Hitno',
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _InfoChip(
                              label: pet.species,
                              bgColor: AppColors.surfacePeachSoft,
                            ),
                            _InfoChip(
                              label: pet.gender,
                              bgColor: AppColors.cardWhite,
                            ),
                            _InfoChip(
                              label: pet.age,
                              bgColor: AppColors.surfaceMint,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              color: AppColors.primaryGreen,
                              size: 20,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: SubtitleTextWidget(
                                pet.location,
                                color: AppColors.ink,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.cardWhite,
                      borderRadius: BorderRadius.circular(22),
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
                        const TitelesTextWidget('O ljubimcu', fontSize: 21),
                        const SizedBox(height: 8),
                        SubtitleTextWidget(
                          pet.description,
                          fontSize: 15,
                          color: AppColors.ink,
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _Badge(
                              label: pet.isVaccinated
                                  ? 'Vakcinisan'
                                  : 'Vakcinacija nije potvrđena',
                              active: pet.isVaccinated,
                            ),
                            _Badge(
                              label: pet.isChipped ? 'Čipovan' : 'Nije čipovan',
                              active: pet.isChipped,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfacePeachSoft,
                      borderRadius: BorderRadius.circular(22),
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
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceMint,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.ink, width: 2),
                          ),
                          child: const Icon(
                            Icons.person_outline,
                            color: AppColors.forestGreen,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SubtitleTextWidget(
                                'Oglašivač',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                              SubtitleTextWidget(
                                pet.advertiserName,
                                fontSize: 16,
                                color: AppColors.ink,
                                fontWeight: FontWeight.w700,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    width: double.infinity,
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
                        onTap: () {
                          final threadId = context
                              .read<MessagesProvider>()
                              .openOrCreateThreadForPet(pet);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ChatConversationScreen(threadId: threadId),
                            ),
                          );
                        },

                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.chat_bubble_outline,
                                color: Colors.white,
                              ),
                              SizedBox(width: 10),
                              SubtitleTextWidget(
                                'Kontaktiraj oglašivača',
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label, required this.bgColor});
  final String label;
  final Color bgColor;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.ink, width: 1.8),
    ),
    child: SubtitleTextWidget(
      label,
      fontSize: 12,
      color: AppColors.ink,
      fontWeight: FontWeight.w700,
    ),
  );
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.active});
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
    decoration: BoxDecoration(
      color: active ? AppColors.surfaceMint : AppColors.surfacePeachSoft,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: AppColors.ink, width: 1.8),
    ),
    child: SubtitleTextWidget(
      label,
      fontSize: 12,
      color: active ? AppColors.forestGreen : AppColors.inkMuted,
      fontWeight: FontWeight.w700,
    ),
  );
}
