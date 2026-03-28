import 'package:cloud_firestore/cloud_firestore.dart';

class TripModel {
  final String tripId;
  final String userId;
  final String fromCity;
  final String toCity;
  final DateTime date;
  final double availableSpaceKg;
  final double pricePerKg;
  final String notes;
  final DateTime createdAt;
  String? travelerName;

  TripModel({
    required this.tripId,
    required this.userId,
    required this.fromCity,
    required this.toCity,
    required this.date,
    required this.availableSpaceKg,
    required this.pricePerKg,
    required this.notes,
    required this.createdAt,
    this.travelerName,
  });

  Map<String, dynamic> toMap() {
    return {
      'tripId': tripId,
      'userId': userId,
      'fromCity': fromCity,
      'toCity': toCity,
      'date': Timestamp.fromDate(date),
      'availableSpaceKg': availableSpaceKg,
      'pricePerKg': pricePerKg,
      'notes': notes,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory TripModel.fromMap(Map<String, dynamic> map) {
    return TripModel(
      tripId: map['tripId'] ?? '',
      userId: map['userId'] ?? '',
      fromCity: map['fromCity'] ?? '',
      toCity: map['toCity'] ?? '',
      date: (map['date'] as Timestamp).toDate(),
      availableSpaceKg: (map['availableSpaceKg'] ?? 0).toDouble(),
      pricePerKg: (map['pricePerKg'] ?? 0).toDouble(),
      notes: map['notes'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
}
