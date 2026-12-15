import 'package:flutter/material.dart';
import 'package:udomime/providers/advertiser_reviews_provider.dart';

import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/widgets/subtitle_text.dart';

class AdvertiserReviewsCard extends StatelessWidget {
  const AdvertiserReviewsCard({
    super.key,
    required this.advertiserName,
    required this.reviews,
    required this.avgRating,
    required this.canRate,
    required this.onRateTap,
  });

  final String advertiserName;
  final List<AdvertiserReviewModel> reviews;
  final double avgRating;
  final bool canRate;
  final VoidCallback onRateTap;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                      advertiserName,
                      fontSize: 16,
                      color: AppColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                    const SizedBox(height: 2),
                    SubtitleTextWidget(
                      reviews.isEmpty
                          ? 'Još nema ocena'
                          : 'Ocena: ${avgRating.toStringAsFixed(1)} / 5 (${reviews.length})',
                      fontSize: 12,
                      color: AppColors.forestGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ],
                ),
              ),
              if (canRate)
                TextButton(
                  onPressed: onRateTap,
                  child: const Text('Oceni'),
                ),
            ],
          ),
          if (reviews.isNotEmpty) ...[
            const SizedBox(height: 12),
            ...reviews.take(3).map(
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
                      crossAxisAlignment: CrossAxisAlignment.start,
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
    );
  }
}
