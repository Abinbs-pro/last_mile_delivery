import 'package:supabase_flutter/supabase_flutter.dart';

class RiderService {
  static Future<void> acceptOrder(String orderId) async {
    try {
      await Supabase.instance.client
          .from('orders')
          .update({'status': 'assigned'})
          .eq('id', orderId);
    } catch (e) {
      throw Exception("Failed to accept order: $e");
    }
  }

  static Future<void> rejectOrder(String orderId) async {
    try {
      await Supabase.instance.client
          .from('orders')
          .update({
            'rider_id': null,
            'is_request_sent': false,
            'status': 'pending',
          })
          .eq('id', orderId);
    } catch (e) {
      throw Exception("Failed to reject order: $e");
    }
  }

  static Future<void> updateStatus(String orderId, String status) async {
    try {
      await Supabase.instance.client
          .from('orders')
          .update({'status': status})
          .eq('id', orderId);
    } catch (e) {
      throw Exception("Failed to update status: $e");
    }
  }

  static Future<void> updateLocation(double lat, double lng) async {
    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user == null) return;

      await Supabase.instance.client.from('rider_locations').upsert({
        'rider_id': user.id,
        'latitude': lat,
        'longitude': lng,
        'is_active': true,
      });
    } catch (e) {
      // Silent fail for background location updates to avoid spamming user
      print("Location update failed: $e");
    }
  }
}
