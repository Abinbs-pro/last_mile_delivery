import 'package:supabase_flutter/supabase_flutter.dart';

class OrderService {
  static final client = Supabase.instance.client;

  static Future<void> placeOrder({
    required String address,
    required double totalAmount,
  }) async {
    final user = client.auth.currentUser;

    if (user == null) throw Exception("User not logged in");

    await client.from('orders').insert({
      'order_number': 'ORD_${DateTime.now().millisecondsSinceEpoch}',
      'user_id': user.id,

      // Pickup (you can change later dynamically)
      'pickup_address': 'Restaurant ABC',
      'pickup_lat': 8.5241,
      'pickup_lng': 76.9366,

      // Delivery
      'delivery_address': address,
      'delivery_lat': 8.5000,
      'delivery_lng': 76.9500,

      // Pricing
      'subtotal': totalAmount - 20,
      'delivery_fee': 20,
      'total': totalAmount,

      // IMPORTANT
      'status': 'pending',
    });
  }
}
