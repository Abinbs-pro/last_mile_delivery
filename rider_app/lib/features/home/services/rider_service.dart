import 'package:supabase_flutter/supabase_flutter.dart';

class RiderService {
  static Future<void> acceptOrder(String orderId) async {
    await Supabase.instance.client
        .from('orders')
        .update({'status': 'assigned'})
        .eq('id', orderId);
  }

  static Future<void> rejectOrder(String orderId) async {
    await Supabase.instance.client
        .from('orders')
        .update({
          'rider_id': null,
          'is_request_sent': false,
          'status': 'pending',
        })
        .eq('id', orderId);
  }

  static Future<void> updateStatus(String orderId, String status) async {
    await Supabase.instance.client
        .from('orders')
        .update({'status': status})
        .eq('id', orderId);
  }

  static Future<void> updateLocation(double lat, double lng) async {
    final user = Supabase.instance.client.auth.currentUser;

    await Supabase.instance.client.from('rider_locations').upsert({
      'rider_id': user!.id,
      'latitude': lat,
      'longitude': lng,
      'is_active': true,
    });
  }
}
