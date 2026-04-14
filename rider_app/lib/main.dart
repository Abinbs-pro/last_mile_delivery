// rider_app/lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/services/supabase_service.dart';
import 'core/services/background_location_service.dart';
import 'config/routes.dart';
import 'config/themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.initialize();
  await BackgroundLocationService.initialize();
  runApp(const ProviderScope(child: RiderApp()));
}

class RiderApp extends StatelessWidget {
  const RiderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Delivery Rider',
      theme: AppTheme.lightTheme,
      initialRoute: Supabase.instance.client.auth.currentUser == null
          ? '/login'
          : '/',
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
