import 'package:flutter/material.dart';
import '../models/food_item.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => Map.unmodifiable(_items);

  List<CartItem> get cartList => _items.values.toList();

  int get itemCount => _items.values.fold(0, (sum, i) => sum + i.quantity);

  double get subtotal => _items.values.fold(0, (sum, i) => sum + i.totalPrice);

  double get deliveryFee {
    if (subtotal == 0) return 0;
    if (subtotal >= 499) return 0; // free delivery
    return 49;
  }

  double get taxes => subtotal * 0.05; // 5% GST

  double get total => subtotal + deliveryFee + taxes;

  bool get isFreeDelivery => subtotal >= 499;

  void addItem(FoodItem food) {
    if (_items.containsKey(food.id)) {
      _items[food.id]!.quantity++;
    } else {
      _items[food.id] = CartItem(food: food);
    }
    notifyListeners();
  }

  void removeItem(String foodId) {
    if (!_items.containsKey(foodId)) return;
    if (_items[foodId]!.quantity > 1) {
      _items[foodId]!.quantity--;
    } else {
      _items.remove(foodId);
    }
    notifyListeners();
  }

  void deleteItem(String foodId) {
    _items.remove(foodId);
    notifyListeners();
  }

  int getQuantity(String foodId) => _items[foodId]?.quantity ?? 0;

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
