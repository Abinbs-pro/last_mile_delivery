import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/food_item.dart';

class ProductsProvider extends ChangeNotifier {
  final SupabaseClient _client = Supabase.instance.client;

  List<FoodItem> _allProducts = [];
  bool _isLoading = true; // start true so spinner shows before first fetch
  String? _error;

  List<FoodItem> get allProducts => _allProducts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<String> get categories {
    final cats = _allProducts.map((p) => p.category).toSet().toList();
    cats.sort();
    return ['All', ...cats];
  }

  List<FoodItem> getByCategory(String category) {
    if (category == 'All') return _allProducts;
    return _allProducts.where((p) => p.category == category).toList();
  }

  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simple query without join to avoid FK dependency issues
      final response = await _client
          .from('products')
          .select()
          .order('created_at', ascending: false);

      debugPrint('[ProductsProvider] fetched ${(response as List).length} products');

      _allProducts = response.map<FoodItem>((row) {
        return FoodItem(
          id: row['id'].toString(),
          name: (row['name'] as String?) ?? '',
          description: (row['description'] as String?) ?? '',
          price: (row['price'] as num?)?.toDouble() ?? 0.0,
          imageUrl: (row['image_url'] as String?) ?? '',
          category: (row['category'] as String?) ?? 'Other',
          rating: (row['rating'] as num?)?.toDouble() ?? 4.0,
          reviewCount: (row['review_count'] as num?)?.toInt() ?? 0,
          isVeg: (row['is_veg'] as bool?) ?? true,
          isBestseller: (row['is_bestseller'] as bool?) ?? false,
          prepTime: (row['prep_time'] as num?)?.toInt() ?? 15,
          restaurantName: (row['restaurant_name'] as String?) ?? 'Restaurant',
          restaurantLat: (row['restaurant_lat'] as num?)?.toDouble() ?? 0.0,
          restaurantLng: (row['restaurant_lng'] as num?)?.toDouble() ?? 0.0,
        );
      }).toList();

      _error = null;
    } catch (e, stack) {
      _error = e.toString();
      debugPrint('[ProductsProvider] error: $e\n$stack');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
