import 'package:flutter/foundation.dart';

class AdReportModel {
  const AdReportModel({
    required this.id,
    required this.adId,
    required this.adName,
    required this.advertiserName,
    required this.reporterName,
    required this.reason,
    required this.comment,
    required this.createdAt,
  });

  final String id;
  final String adId;
  final String adName;
  final String advertiserName;
  final String reporterName;
  final String reason;
  final String comment;
  final DateTime createdAt;
}

class AdReportsProvider extends ChangeNotifier {
  final List<AdReportModel> _reports = [];

  List<AdReportModel> get reports => List.unmodifiable(_reports);

  void addReport({
    required String adId,
    required String adName,
    required String advertiserName,
    required String reporterName,
    required String reason,
    String comment = '',
  }) {
    final report = AdReportModel(
      id: 'rep-${DateTime.now().millisecondsSinceEpoch}',
      adId: adId,
      adName: adName,
      advertiserName: advertiserName,
      reporterName: reporterName.trim().isEmpty
          ? 'Registrovani korisnik'
          : reporterName.trim(),
      reason: reason.trim(),
      comment: comment.trim(),
      createdAt: DateTime.now(),
    );
    _reports.insert(0, report);
    notifyListeners();
  }

  void dismissReport(String reportId) {
    _reports.removeWhere((r) => r.id == reportId);
    notifyListeners();
  }

  void removeReportsForAd(String adId) {
    _reports.removeWhere((r) => r.adId == adId);
    notifyListeners();
  }
}
