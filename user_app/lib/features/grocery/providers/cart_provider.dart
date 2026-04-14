import 'package:flutter/material.dart';
import 'product_provider.dart';

class CartProvider with ChangeNotifier {
  final Map<int, int> _items = {};

  Map<int, int> get items => _items;

  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id] = _items[product.id]! + 1;
    } else {
      _items[product.id] = 1;
    }
    notifyListeners();
  }

  int get totalItems => _items.values.fold(0, (sum, item) => sum + item);
}
