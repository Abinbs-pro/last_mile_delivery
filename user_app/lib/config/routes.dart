import 'package:flutter/material.dart';
import 'package:user_app/features/home/screens/home_screen.dart';
import 'package:user_app/features/home/widgets/bottom_nav.dart';
import 'package:user_app/features/map/screens/delivery_tracking_screen.dart';
import 'package:user_app/features/map/screens/pickup_screen.dart';
import 'package:user_app/features/orders/screens/send_package_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String pickup = '/pickup';
  static const String sendPackage = '/sendPackage';
  static const String tracking = '/tracking';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const MainScreen());

      case pickup:
        return MaterialPageRoute(builder: (_) => const PickupScreen());

      case sendPackage:
        return MaterialPageRoute(builder: (_) => const SendPackageScreen());

      case tracking:
        final args = settings.arguments as Map;

        return MaterialPageRoute(
          builder: (_) => DeliveryTrackingScreen(
            pickup: args['pickup'],
            drop: args['drop'],
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("No Route Found"))),
        );
    }
  }
}
