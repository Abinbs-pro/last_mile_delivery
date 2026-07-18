import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../core/services/supabase_service.dart';
import '../../auth/providers/auth_provider.dart';

final restaurantProvider =
    StateNotifierProvider<
      RestaurantNotifier,
      AsyncValue<Map<String, dynamic>?>
    >((ref) {
      return RestaurantNotifier(ref);
    });

class RestaurantNotifier
    extends StateNotifier<AsyncValue<Map<String, dynamic>?>> {
  final Ref _ref;

  RestaurantNotifier(this._ref) : super(const AsyncValue.loading()) {
    fetchRestaurantDetails();
  }

  Future<void> fetchRestaurantDetails() async {
    final user = _ref.read(authProvider).value;
    if (user == null) {
      state = const AsyncValue.data(null);
      return;
    }

    state = const AsyncValue.loading();
    try {
      final restaurant = await SupabaseService.client
          .from('restaurants')
          .select()
          .eq('admin_id', user.id)
          .single();

      state = AsyncValue.data(restaurant);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<List<Map<String, dynamic>>> fetchProducts(String restaurantId) async {
    try {
      final response = await SupabaseService.client
          .from('products')
          .select()
          .eq('restaurant_id', restaurantId)
          .order('created_at', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      return [];
    }
  }

  Future<int> fetchOrderCount(String restaurantId) async {
    try {
      // Assuming 'orders' table has a 'restaurant_id' column
      final response = await SupabaseService.client
          .from('orders')
          .select('id')
          .eq('restaurant_id', restaurantId);

      // In Supabase client, count is returned differently depending on version/config
      // For now, let's just get the length of the list if count is not available
      return (response as List).length;
    } catch (e) {
      return 0;
    }
  }

  Future<void> addProduct({
    required String restaurantId,
    required String name,
    required String description,
    required double price,
    required String category,
    required bool isVeg,
    required int prepTime,
    String? imageUrl,
  }) async {
    try {
      await SupabaseService.client.from('products').insert({
        'restaurant_id': restaurantId,
        'name': name,
        'description': description,
        'price': price,
        'category': category,
        'is_veg': isVeg,
        'prep_time': prepTime,
        'image_url': ?imageUrl,
      });
      // Refresh or notify UI
    } catch (e) {
      rethrow;
    }
  }
}

final productsProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String>((
      ref,
      restaurantId,
    ) async {
      return ref.read(restaurantProvider.notifier).fetchProducts(restaurantId);
    });

final orderCountProvider = FutureProvider.family<int, String>((
  ref,
  restaurantId,
) async {
  return ref.read(restaurantProvider.notifier).fetchOrderCount(restaurantId);
});
