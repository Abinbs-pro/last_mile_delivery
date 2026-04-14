// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:user_app/features/food_delivery/providers/cart_provider.dart';
// import 'package:user_app/features/grocery/providers/product_provider.dart';
// import 'package:user_app/features/grocery/screens/grocery_home_page.dart';

// class GroceryWrapper extends StatelessWidget {
//   const GroceryWrapper({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => ProductProvider()),
//         ChangeNotifierProvider(create: (_) => CartProvider()),
//       ],
//       builder: (context, child) {
//         // ✅ NEW context WITH providers
//         // return const GroceryHomePage();
//       },
//     );
//   }
// }
