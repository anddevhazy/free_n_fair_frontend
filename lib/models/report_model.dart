import 'package:free_n_fair/models/dataset_model.dart';

class ReportModel {
  final int totalRecords;
  final int anomaliesDetected;
  final List<DatasetModel> anomalyDetails;
  final String timestamp;

  ReportModel({
    required this.totalRecords,
    required this.anomaliesDetected,
    required this.anomalyDetails,
    required this.timestamp,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      totalRecords: json['totalRecords'],
      anomaliesDetected: json['anomaliesDetected'],
      anomalyDetails:
          (json['anomalyDetails'] as List)
              .map((e) => DatasetModel.fromJson(e))
              .toList(),
      timestamp: json['timestamp'],
    );
  }
}
