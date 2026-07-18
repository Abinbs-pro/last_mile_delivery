import 'dart:io';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context);
  }
}

void main() async {
  HttpOverrides.global = MyHttpOverrides();
  
  // Set up mock binary messenger for shared preferences if needed
  // But actually, we can initialize raw SupabaseClient instead of Supabase.initialize!
  // SupabaseClient does not use SharedPreferences or Flutter plugins at all!
  final client = SupabaseClient(
    "https://rknkcbgpuabbbcfyqked.supabase.co",
    "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJrbmtjYmdwdWFiYmJjZnlxa2VkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMxMTkyOTQsImV4cCI6MjA4ODY5NTI5NH0.YlJxLDDGVkrJsf_h3ww5bTJc9I9Gc1qIY3C82JmlolM",
  );

  print("Initialized SupabaseClient directly (bypassing Flutter plugins).");

  try {
    final orders = await client.from('orders').select().limit(1);
    print('ORDERS SAMPLE ROW: $orders');
  } catch (e) {
    print('ORDERS FAILED: $e');
  }

  try {
    final products = await client.from('products').select().limit(1);
    print('PRODUCTS SAMPLE ROW: $products');
  } catch (e) {
    print('PRODUCTS FAILED: $e');
  }

  try {
    final riderLocations = await client.from('rider_locations').select().limit(1);
    print('RIDER LOCATIONS SAMPLE ROW: $riderLocations');
  } catch (e) {
    print('RIDER LOCATIONS FAILED: $e');
  }

  exit(0);
}
