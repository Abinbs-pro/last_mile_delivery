import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/order_model.dart';

final orderStreamProvider = StreamProvider((ref) {
  final client = Supabase.instance.client;
  final user = client.auth.currentUser;

  return client
      .from('orders')
      .stream(primaryKey: ['id'])
      .map((data) => data.where((e) => e['rider_id'] == user!.id).toList());
});
