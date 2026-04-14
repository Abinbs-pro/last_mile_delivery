import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:user_app/config/routes.dart';
import 'package:user_app/core/constants/themes.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://rknkcbgpuabbbcfyqked.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJrbmtjYmdwdWFiYmJjZnlxa2VkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMxMTkyOTQsImV4cCI6MjA4ODY5NTI5NH0.YlJxLDDGVkrJsf_h3ww5bTJc9I9Gc1qIY3C82JmlolM",
  );

  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: QuickMileApp()));
}
