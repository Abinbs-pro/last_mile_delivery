// admin_app/lib/main.dart
import 'package:admin_app/core/constants/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/services/supabase_service.dart';
import 'config/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.initialize();
  
  bool isLoggedIn = false;
  try {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  } catch (_) {}

  runApp(ProviderScope(child: AdminApp(isLoggedIn: isLoggedIn)));
}

class AdminApp extends StatelessWidget {
  final bool isLoggedIn;
  const AdminApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quick Mile Admin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: isLoggedIn ? '/' : '/onboarding',
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
