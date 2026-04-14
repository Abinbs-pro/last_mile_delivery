import 'package:supabase_flutter/supabase_flutter.dart';

class OrderActions {
  static final client = Supabase.instance.client;

  static Future<void> acceptOrder(String orderId) async {
    final user = client.auth.currentUser;

    await client
        .from('orders')
        .update({
          'status': 'assigned',
          'rider_id': user!.id,
          'assigned_at': DateTime.now().toIso8601String(),
        })
        .eq('id', orderId);
  }

  static Future<void> rejectOrder(String orderId) async {
    await client.from('orders').update({'status': 'pending'}).eq('id', orderId);
  }
}
