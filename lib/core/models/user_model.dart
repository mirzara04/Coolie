class UserModel {
  final String userId;
  final String name;
  final String email;
  final double rating;
  final String? profileImage;

  UserModel({
    required this.userId,
    required this.name,
    required this.email,
    this.rating = 5.0,
    this.profileImage,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'rating': rating,
      'profileImage': profileImage,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      rating: (map['rating'] ?? 5.0).toDouble(),
      profileImage: map['profileImage'],
    );
  }
}
