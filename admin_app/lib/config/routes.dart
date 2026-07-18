import 'package:admin_app/features/dashboard/screens/dashboard_screen.dart';
import 'package:admin_app/features/orders/screens/orders_management_screen.dart';
import 'package:flutter/material.dart';

import '../features/riders/screens/rider_management_screen.dart';
import '../features/settings/screens/settings_screen.dart';
import '../features/onboarding/screens/onboarding_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/signup_screen.dart';

class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/onboarding':
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/signup':
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case '/':
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case '/orders':
        return MaterialPageRoute(
          builder: (_) => const OrdersManagementScreen(),
        );
      case '/riders':
        return MaterialPageRoute(builder: (_) => const RiderManagementScreen());
      case '/settings':
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
