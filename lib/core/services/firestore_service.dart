import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/trip_model.dart';
import '../models/package_model.dart';
import '../models/chat_model.dart';
import '../models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Uuid _uuid = const Uuid();

  // TRIP OPERATIONS
  Future<void> createTrip(TripModel trip) async {
    await _firestore.collection('trips').doc(trip.tripId).set(trip.toMap());
  }

  Stream<List<TripModel>> getTrips({String? fromCity, String? toCity}) {
    Query query = _firestore.collection('trips');

    if (fromCity != null && fromCity.isNotEmpty) {
      query = query.where('fromCity', isEqualTo: fromCity);
    }
    if (toCity != null && toCity.isNotEmpty) {
      query = query.where('toCity', isEqualTo: toCity);
    }

    return query.orderBy('createdAt', descending: true).snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => TripModel.fromMap(doc.data() as Map<String, dynamic>))
              .toList(),
        );
  }

  Future<TripModel?> getTripById(String tripId) async {
    DocumentSnapshot doc = await _firestore.collection('trips').doc(tripId).get();
    if (doc.exists) {
      return TripModel.fromMap(doc.data() as Map<String, dynamic>);
    }
    return null;
  }

  // PACKAGE OPERATIONS
  Future<void> createPackage(PackageModel package) async {
    await _firestore
        .collection('packages')
        .doc(package.packageId)
        .set(package.toMap());
  }

  Stream<List<PackageModel>> getPackages({String? userId}) {
    Query query = _firestore.collection('packages');

    if (userId != null) {
      query = query.where('userId', isEqualTo: userId);
    }

    return query.orderBy('createdAt', descending: true).snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) =>
                  PackageModel.fromMap(doc.data() as Map<String, dynamic>))
              .toList(),
        );
  }

  // CHAT OPERATIONS
  Future<String> createOrGetChat(String userId1, String userId2) async {
    // Check if chat already exists
    QuerySnapshot existingChats = await _firestore
        .collection('chats')
        .where('participants', arrayContains: userId1)
        .get();

    for (var doc in existingChats.docs) {
      List<String> participants =
          List<String>.from(doc['participants'] as List);
      if (participants.contains(userId2)) {
        return doc.id;
      }
    }

    // Create new chat
    String chatId = _uuid.v4();
    ChatModel chat = ChatModel(
      chatId: chatId,
      participants: [userId1, userId2],
      lastMessage: '',
      updatedAt: DateTime.now(),
    );

    await _firestore.collection('chats').doc(chatId).set(chat.toMap());
    return chatId;
  }

  Future<void> sendMessage(MessageModel message) async {
    // Add message
    await _firestore
        .collection('messages')
        .doc(message.messageId)
        .set(message.toMap());

    // Update chat
    await _firestore.collection('chats').doc(message.chatId).update({
      'lastMessage': message.text,
      'updatedAt': Timestamp.fromDate(message.timestamp),
    });
  }

  Stream<List<MessageModel>> getMessages(String chatId) {
    return _firestore
        .collection('messages')
        .where('chatId', isEqualTo: chatId)
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) =>
                  MessageModel.fromMap(doc.data() as Map<String, dynamic>))
              .toList(),
        );
  }

  // USER OPERATIONS
  Future<UserModel?> getUserById(String userId) async {
    DocumentSnapshot doc =
        await _firestore.collection('users').doc(userId).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data() as Map<String, dynamic>);
    }
    return null;
  }

  Future<int> getUserTripCount(String userId) async {
    QuerySnapshot snapshot = await _firestore
        .collection('trips')
        .where('userId', isEqualTo: userId)
        .get();
    return snapshot.docs.length;
  }

  Future<int> getUserPackageCount(String userId) async {
    QuerySnapshot snapshot = await _firestore
        .collection('packages')
        .where('userId', isEqualTo: userId)
        .get();
    return snapshot.docs.length;
  }
}
