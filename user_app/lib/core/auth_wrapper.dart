import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:user_app/core/services/shared_preferences_service.dart';
import 'package:user_app/features/auth/screens/login_screen.dart';
import 'package:user_app/features/auth/screens/onboarding_screen.dart';
import 'package:user_app/features/home/screens/home_screen.dart';
import 'package:user_app/features/home/widgets/bottom_nav.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool loading = true;
  bool firstTime = false;

  @override
  void initState() {
    super.initState();
    checkFirstTime();
  }

  Future<void> checkFirstTime() async {
    final prefs = await SharedPreferencesService.getInstance();
    firstTime = prefs.getBool("first_time") ?? true;

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final user = Supabase.instance.client.auth.currentUser;

    if (user == null) {
      if (firstTime) {
        return OnboardingScreen(
          onFinished: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            );
          },
        );
      }

      return const LoginScreen();
    }

    return const MainScreen();
  }
}
