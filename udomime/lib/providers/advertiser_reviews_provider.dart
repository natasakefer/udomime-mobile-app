import 'package:flutter/foundation.dart';

class AdvertiserReviewModel {
  const AdvertiserReviewModel({
    required this.id,
    required this.advertiserName,
    required this.reviewerName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  final String id;
  final String advertiserName;
  final String reviewerName;
  final int rating;
  final String comment;
  final DateTime createdAt;
}

class AdvertiserReviewsProvider extends ChangeNotifier {
  final List<AdvertiserReviewModel> _reviews = [];

  List<AdvertiserReviewModel> get allReviews => List.unmodifiable(_reviews);

  List<AdvertiserReviewModel> reviewsFor(String advertiserName) {
    final target = advertiserName.trim().toLowerCase();
    return _reviews
        .where((r) => r.advertiserName.trim().toLowerCase() == target)
        .toList();
  }

  double averageRatingFor(String advertiserName) {
    final list = reviewsFor(advertiserName);
    if (list.isEmpty) return 0;
    final sum = list.fold<int>(0, (acc, item) => acc + item.rating);
    return sum / list.length;
  }

  void addReview({
    required String advertiserName,
    required String reviewerName,
    required int rating,
    String comment = '',
  }) {
    final clampedRating = rating.clamp(1, 5);
    final review = AdvertiserReviewModel(
      id: 'rev-${DateTime.now().millisecondsSinceEpoch}',
      advertiserName: advertiserName.trim(),
      reviewerName: reviewerName.trim().isEmpty
          ? 'Korisnik UdomiMe'
          : reviewerName.trim(),
      rating: clampedRating,
      comment: comment.trim(),
      createdAt: DateTime.now(),
    );
    _reviews.insert(0, review);
    notifyListeners();
  }
}
