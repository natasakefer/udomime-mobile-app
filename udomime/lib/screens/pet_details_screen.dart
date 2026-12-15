import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:udomime/providers/auth_provider.dart';
import 'package:udomime/providers/messages_provider.dart';
import 'package:udomime/screens/chat_conversation_screen.dart';
import 'package:udomime/widgets/pet_details/add_review_dialog.dart';
import 'package:udomime/widgets/pet_details/advertiser_reviews_card.dart';
import 'package:udomime/widgets/pet_details/pet_header_card.dart';
import 'package:udomime/widgets/pet_details/pet_status_badge.dart';
import 'package:udomime/widgets/pet_details/report_ad_dialog.dart';
import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/providers/ad_reports_provider.dart';
import 'package:udomime/providers/advertiser_reviews_provider.dart';
import 'package:udomime/providers/pet_ads_provider.dart';
import 'package:udomime/widgets/favorite_button_widget.dart';
import 'package:udomime/widgets/subtitle_text.dart';
import 'package:udomime/widgets/titles_text.dart';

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
      builder: (ctx) => ReportAdDialog(adName: adName),
    );

    if (result == null || !context.mounted) return;

    final reason = (result['reason'] as String?)?.trim() ?? '';
    final comment = (result['comment'] as String?)?.trim() ?? '';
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
      builder: (ctx) => AddReviewDialog(advertiserName: advertiserName),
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
                  PetHeaderCard(pet: pet),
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
                            PetStatusBadge(
                              label: pet.isVaccinated
                                  ? 'Vakcinisan'
                                  : 'Vakcinacija nije potvrđena',
                              active: pet.isVaccinated,
                            ),
                            PetStatusBadge(
                              label: pet.isChipped ? 'Čipovan' : 'Nije čipovan',
                              active: pet.isChipped,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  AdvertiserReviewsCard(
                    advertiserName: pet.advertiserName,
                    reviews: advertiserReviews,
                    avgRating: avgRating,
                    canRate: auth.isLoggedIn,
                    onRateTap: () => _showAddReviewDialog(
                      context,
                      advertiserName: pet.advertiserName,
                      reviewerName: auth.name,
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
