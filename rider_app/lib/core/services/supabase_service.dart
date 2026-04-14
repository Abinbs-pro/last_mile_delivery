import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: "https://rknkcbgpuabbbcfyqked.supabase.co",
      anonKey:
          "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJrbmtjYmdwdWFiYmJjZnlxa2VkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMxMTkyOTQsImV4cCI6MjA4ODY5NTI5NH0.YlJxLDDGVkrJsf_h3ww5bTJc9I9Gc1qIY3C82JmlolM",
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
