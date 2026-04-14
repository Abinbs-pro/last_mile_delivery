import 'package:flutter_riverpod/flutter_riverpod.dart';

final onlineStatusProvider = StateProvider<bool>((ref) => false);

final earningsProvider = StateProvider<double>((ref) => 0);

final orderProvider = StateProvider<Map<String, dynamic>?>((ref) => null);
