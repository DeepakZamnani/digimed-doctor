import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digimed_doctor/screens/home/home.dart';

class HealthCheckupRecord {
  final String id;
  final String symptoms;
  final String language;
  final List<PredictionData> predictions;
  final double highestProbability;
  final Map<String, dynamic> analysis;
  final DateTime timestamp;
  final String userId;

  HealthCheckupRecord({
    required this.id,
    required this.symptoms,
    required this.language,
    required this.predictions,
    required this.highestProbability,
    required this.analysis,
    required this.timestamp,
    required this.userId,
  });

  factory HealthCheckupRecord.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return HealthCheckupRecord(
      id: doc.id,
      symptoms: data['symptoms'] ?? '',
      language: data['language'] ?? 'en',
      predictions:
          (data['predictions'] as List<dynamic>?)
              ?.map((p) => PredictionData.fromMap(p as Map<String, dynamic>))
              .toList() ??
          [],
      highestProbability: (data['highest_probability'] ?? 0).toDouble(),
      analysis: data['analysis'] as Map<String, dynamic>? ?? {},
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      userId: data['user_id'] ?? '',
    );
  }
}

class PredictionData {
  final String disease;
  final double probability;
  final String treatment;
  final String recommendation;

  PredictionData({
    required this.disease,
    required this.probability,
    required this.treatment,
    required this.recommendation,
  });

  factory PredictionData.fromMap(Map<String, dynamic> map) {
    return PredictionData(
      disease: map['disease'] ?? '',
      probability: (map['probability'] ?? 0).toDouble(),
      treatment: map['treatment'] ?? '',
      recommendation: map['recommendation'] ?? '',
    );
  }
}
