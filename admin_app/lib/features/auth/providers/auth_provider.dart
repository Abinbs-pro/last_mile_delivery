import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/services/supabase_service.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((
  ref,
) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  AuthNotifier() : super(const AsyncValue.data(null)) {
    _init();
  }

  void _init() {
    state = AsyncValue.data(SupabaseService.client.auth.currentUser);
    SupabaseService.client.auth.onAuthStateChange.listen((data) async {
      state = AsyncValue.data(data.session?.user);
      try {
        final prefs = await SharedPreferences.getInstance();
        if (data.session != null) {
          await prefs.setBool('isLoggedIn', true);
        } else {
          await prefs.setBool('isLoggedIn', false);
        }
      } catch (_) {
        // Safe fallback in case SharedPreferences has issues
      }
    });
  }

  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final response = await SupabaseService.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      state = AsyncValue.data(response.user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    required String restaurantName,
    required String restaurantDetails,
    required String restaurantType,
  }) async {
    state = const AsyncValue.loading();
    try {
      final response = await SupabaseService.client.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': name,
          'restaurant_name': restaurantName,
          'role': 'admin',
        },
      );

      final user = response.user;
      if (user != null) {
        // Insert restaurant details
        await SupabaseService.client.from('restaurants').insert({
          'admin_id': user.id,
          'name': restaurantName,
          'details': restaurantDetails,
          'type': restaurantType,
          'email': email,
          'owner_name': name,
        });
      }

      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> signOut() async {
    await SupabaseService.client.auth.signOut();
  }
}
