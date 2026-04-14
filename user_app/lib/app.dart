import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:user_app/features/food_delivery/providers/cart_provider.dart';
import 'core/auth_wrapper.dart';

class QuickMileApp extends StatelessWidget {
  const QuickMileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        title: 'QuickMile',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        home: const AuthWrapper(),
      ),
    );
  }
}
