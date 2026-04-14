import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Product {
  final int id;
  final String title;
  final String image;
  final double price;

  Product({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      price: (json['price'] as num).toDouble(),
    );
  }
}

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool isLoading = false;

  List<Product> get products => _products;

  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    final res = await http.get(Uri.parse("https://fakestoreapi.com/products"));

    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      _products = (data as List).map((e) => Product.fromJson(e)).toList();
    }

    isLoading = false;
    notifyListeners();
  }
}
