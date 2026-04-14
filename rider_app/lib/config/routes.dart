import 'package:flutter/material.dart';
import 'package:rider_app/features/auth/screens/login_screen.dart';
import 'package:rider_app/features/auth/screens/register_screen.dart';
import 'package:rider_app/features/home/screens/home_screen.dart';

class AppRoutes {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case '/signup':
        return MaterialPageRoute(builder: (_) => const SignupScreen());

      case '/':
        return MaterialPageRoute(builder: (_) => const RiderHomeScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("No Route Found"))),
        );
    }
  }
}
