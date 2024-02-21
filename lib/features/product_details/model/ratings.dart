import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class RatingsModel {
  final String userId;
  final double rating;
  RatingsModel({
    required this.userId,
    required this.rating,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'rating': rating,
    };
  }

  factory RatingsModel.fromMap(Map<String, dynamic> map) {
    return RatingsModel(
      userId: map['userId'] as String,
      rating: map['rating']?.toDouble() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory RatingsModel.fromJson(String source) => RatingsModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
