import 'package:e_commerce_session/core/services/api_keys.dart';

class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json[ApiKeys.id],
      title: json[ApiKeys.title],
      price: (json[ApiKeys.price]),// as num).toDouble(),
      description: json[ApiKeys.description],
      category: json[ApiKeys.category],
      image: json[ApiKeys.image],
    );
  }
}
