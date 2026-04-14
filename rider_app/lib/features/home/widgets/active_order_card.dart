import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> acceptOrder(String orderId) async {
  await Supabase.instance.client
      .from('orders')
      .update({'status': 'assigned'})
      .eq('id', orderId);
}

Future<void> rejectOrder(String orderId) async {
  await Supabase.instance.client
      .from('orders')
      .update({'rider_id': null, 'is_request_sent': false, 'status': 'pending'})
      .eq('id', orderId);
}
