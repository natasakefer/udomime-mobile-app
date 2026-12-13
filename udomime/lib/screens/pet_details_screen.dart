import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:udomime/providers/auth_provider.dart';
import 'package:udomime/providers/messages_provider.dart';
import 'package:udomime/screens/chat_conversation_screen.dart';

import '../consts/app_colors.dart';
import '../providers/ad_reports_provider.dart';
import '../providers/advertiser_reviews_provider.dart';
import '../providers/pet_ads_provider.dart';
import '../widgets/favorite_button_widget.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/titles_text.dart';

class PetDetailsScreen extends StatelessWidget {
  const PetDetailsScreen({super.key});
  static const routeName = '/pet-details';

  Future<void> _showReportAdDialog(
    BuildContext context, {
    required String adId,
    required String adName,
    required String advertiserName,
    required String reporterName,
  }) async {
    final result = await showDialog<Map<String, dynamic>?>(
      context: context,
      builder: (ctx) => _ReportAdDialog(adName: adName),
    );

    if (result == null || !context.mounted) return;

    final reason = result['reason']?.trim() ?? '';
    final comment = result['comment']?.trim() ?? '';
    if (reason.isEmpty) return;

    FocusManager.instance.primaryFocus?.unfocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      context.read<AdReportsProvider>().addReport(
            adId: adId,
            adName: adName,
            advertiserName: advertiserName,
            reporterName: reporterName,
            reason: reason,
            comment: comment,
          );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Prijava je poslata administratoru.')),
      );
    });
  }

  Future<void> _showAddReviewDialog(
    BuildContext context, {
    required String advertiserName,
    required String reviewerName,
  }) async {
    final result = await showDialog<Map<String, dynamic>?>(
      context: context,
      builder: (ctx) => _AddReviewDialog(advertiserName: advertiserName),
    );

    if (result == null || !context.mounted) return;

    final rating = (result['rating'] as int?) ?? 5;
    final comment = (result['comment'] as String?)?.trim() ?? '';

    FocusManager.instance.primaryFocus?.unfocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      context.read<AdvertiserReviewsProvider>().addReview(
            advertiserName: advertiserName,
            reviewerName: reviewerName,
            rating: rating,
            comment: comment,
          );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Recenzija je sačuvana.')),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)?.settings.arguments as String?;
    final pet = id == null ? null : context.watch<PetAdsProvider>().findById(id);
    final auth = context.watch<AuthProvider>();
    final reviewsProvider = context.watch<AdvertiserReviewsProvider>();

    if (pet == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Oglas nije pronađen.')),
      );
    }

    final advertiserReviews = reviewsProvider.reviewsFor(pet.advertiserName);
    final avgRating = reviewsProvider.averageRatingFor(pet.advertiserName);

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
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                if (pet.status == 'Udomljen')
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryGreen,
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
                                      'Udomljen',
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: AppColors.surfaceMint,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.ink,
                                  width: 2,
                                ),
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
                                  const SizedBox(height: 2),
                                  SubtitleTextWidget(
                                    advertiserReviews.isEmpty
                                        ? 'Još nema ocena'
                                        : 'Ocena: ${avgRating.toStringAsFixed(1)} / 5 (${advertiserReviews.length})',
                                    fontSize: 12,
                                    color: AppColors.forestGreen,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ],
                              ),
                            ),
                            if (auth.isLoggedIn)
                              TextButton(
                                onPressed: () => _showAddReviewDialog(
                                  context,
                                  advertiserName: pet.advertiserName,
                                  reviewerName: auth.name,
                                ),
                                child: const Text('Oceni'),
                              ),
                          ],
                        ),
                        if (advertiserReviews.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          ...advertiserReviews.take(3).map(
                                (rev) => Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.cardWhite,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: AppColors.ink,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SubtitleTextWidget(
                                        '${rev.reviewerName} · ${rev.rating}/5 ★',
                                        fontSize: 12,
                                        color: AppColors.ink,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      if (rev.comment.isNotEmpty) ...[
                                        const SizedBox(height: 3),
                                        SubtitleTextWidget(
                                          rev.comment,
                                          fontSize: 12.5,
                                          color: AppColors.inkMuted,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                        ],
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
                  if (auth.isLoggedIn) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => _showReportAdDialog(
                          context,
                          adId: pet.id,
                          adName: pet.name,
                          advertiserName: pet.advertiserName,
                          reporterName: auth.name,
                        ),
                        icon: const Icon(
                          Icons.flag_outlined,
                          color: AppColors.ink,
                        ),
                        label: const SubtitleTextWidget(
                          'Prijavi oglas',
                          fontSize: 14,
                          color: AppColors.ink,
                          fontWeight: FontWeight.w700,
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.cardWhite,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          side: const BorderSide(
                            color: AppColors.ink,
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddReviewDialog extends StatefulWidget {
  const _AddReviewDialog({required this.advertiserName});
  final String advertiserName;

  @override
  State<_AddReviewDialog> createState() => _AddReviewDialogState();
}

class _AddReviewDialogState extends State<_AddReviewDialog> {
  int _rating = 5;
  late final TextEditingController _commentCtrl;

  @override
  void initState() {
    super.initState();
    _commentCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Oceni oglašivača'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Oglašivač: ${widget.advertiserName}'),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              isExpanded: true,
              value: _rating,
              decoration: const InputDecoration(labelText: 'Ocena (1–5)'),
              items: [5, 4, 3, 2, 1]
                  .map(
                    (r) => DropdownMenuItem<int>(
                      value: r,
                      child: Text('$r / 5 ★'),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() => _rating = val);
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _commentCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Kratak komentar (opciono)',
                hintText: 'npr. Brz i korektan dogovor',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
            Navigator.pop(context);
          },
          child: const Text('Otkaži'),
        ),
        FilledButton(
          onPressed: () {
            final commentText = _commentCtrl.text.trim();
            FocusScope.of(context).unfocus();
            Navigator.pop(context, {
              'rating': _rating,
              'comment': commentText,
            });
          },
          child: const Text('Sačuvaj'),
        ),
      ],
    );
  }
}

class _ReportAdDialog extends StatefulWidget {
  const _ReportAdDialog({required this.adName});
  final String adName;

  @override
  State<_ReportAdDialog> createState() => _ReportAdDialogState();
}

class _ReportAdDialogState extends State<_ReportAdDialog> {
  static const List<String> _reasons = [
    'Netačne informacije o ljubimcu',
    'Neprimeren ili uvredljiv sadržaj',
    'Sumnja na prevaru / zloupotrebu',
    'Duplikat oglasa',
  ];

  String _selectedReason = _reasons.first;
  late final TextEditingController _commentCtrl;

  @override
  void initState() {
    super.initState();
    _commentCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Prijavi oglas'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Oglas: ${widget.adName}'),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              isExpanded: true,
              value: _selectedReason,
              decoration: const InputDecoration(labelText: 'Razlog prijave'),
              items: _reasons
                  .map(
                    (r) => DropdownMenuItem<String>(
                      value: r,
                      child: Text(
                        r,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() => _selectedReason = val);
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _commentCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Dodatni komentar (opciono)',
                hintText: 'Opišite ukratko problem...',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
            Navigator.pop(context);
          },
          child: const Text('Otkaži'),
        ),
        FilledButton(
          onPressed: () {
            final commentText = _commentCtrl.text.trim();
            FocusScope.of(context).unfocus();
            Navigator.pop(context, {
              'reason': _selectedReason,
              'comment': commentText,
            });
          },
          child: const Text('Pošalji prijavu'),
        ),
      ],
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
