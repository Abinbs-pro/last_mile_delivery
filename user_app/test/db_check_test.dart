import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Mock SharedPreferences channel to avoid MissingPluginException
  const MethodChannel('plugins.flutter.io/shared_preferences')
      .setMockMethodCallHandler((MethodCall methodCall) async {
    if (methodCall.method == 'getAll') {
      return <String, dynamic>{};
    }
    return null;
  });

  test('inspect database schema', () async {
    await Supabase.initialize(
      url: "https://rknkcbgpuabbbcfyqked.supabase.co",
      anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJrbmtjYmdwdWFiYmJjZnlxa2VkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMxMTkyOTQsImV4cCI6MjA4ODY5NTI5NH0.YlJxLDDGVkrJsf_h3ww5bTJc9I9Gc1qIY3C82JmlolM",
    );
    final client = Supabase.instance.client;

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
  });
}
