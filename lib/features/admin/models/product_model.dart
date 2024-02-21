// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:deliver/features/product_details/model/ratings.dart';

class ProductModel {
  final String name;
  final String description;
  final int quantity;
  final List<dynamic> images;
  final String category;
  final String? id;
  final double price;
  final List<RatingsModel>? ratings;

  ProductModel(
      {required this.name,
      required this.description,
      required this.quantity,
      required this.images,
      required this.category,
      required this.price,
      this.id,
      this.ratings});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'description': description,
      'quantity': quantity,
      'images': images,
      'category': category,
      'price': price,
      '_id': id,
      'ratings': ratings
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
        name: map['name'] as String,
        description: map['description'] as String,
        quantity: map['quantity'] as int,
        images: List<dynamic>.from((map['images'] as List<dynamic>)),
        category: map['category'] as String,
        price: map['price'].toDouble(),
        id: map['_id'],
        ratings: map['ratings'] != null
            ? List<RatingsModel>.from(
                map['ratings'].map((x) => RatingsModel.fromMap(x)),
              )
            : null);
  }

  String toJson() => json.encode(toMap());

  factory ProductModel.fromJson(String source) => ProductModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
