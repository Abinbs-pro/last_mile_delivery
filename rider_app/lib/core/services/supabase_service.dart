import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static Future<void> initialize() async {
    await Supabase.initialize(url: "xxxxx", anonKey: "xxxxxx");
  }

  static SupabaseClient get client => Supabase.instance.client;
}
