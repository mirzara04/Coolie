import 'package:cloud_firestore/cloud_firestore.dart';

class PackageModel {
  final String packageId;
  final String userId;
  final String fromCity;
  final String toCity;
  final double weightKg;
  final String description;
  final double budget;
  final DateTime createdAt;

  PackageModel({
    required this.packageId,
    required this.userId,
    required this.fromCity,
    required this.toCity,
    required this.weightKg,
    required this.description,
    required this.budget,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'packageId': packageId,
      'userId': userId,
      'fromCity': fromCity,
      'toCity': toCity,
      'weightKg': weightKg,
      'description': description,
      'budget': budget,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory PackageModel.fromMap(Map<String, dynamic> map) {
    return PackageModel(
      packageId: map['packageId'] ?? '',
      userId: map['userId'] ?? '',
      fromCity: map['fromCity'] ?? '',
      toCity: map['toCity'] ?? '',
      weightKg: (map['weightKg'] ?? 0).toDouble(),
      description: map['description'] ?? '',
      budget: (map['budget'] ?? 0).toDouble(),
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
}
