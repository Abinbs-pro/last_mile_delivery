import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:user_app/features/auth/screens/login_screen.dart';
import 'package:user_app/core/constants/colors.dart';
import 'package:user_app/features/orders/screens/order_history_screen.dart';
import 'package:user_app/features/profile/widgets/profile_menu_item.dart';
import 'package:user_app/features/profile/widgets/address_card.dart';
import 'edit_profile_screen.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _supabase = Supabase.instance.client;

  Future<void> logout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text("Logout"),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _supabase.auth.signOut();
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final user = _supabase.auth.currentUser;

    final bg = theme.scaffoldBackgroundColor;
    final cardColor = isDark ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;

    if (user == null)
      return const Scaffold(body: Center(child: Text("Not logged in")));

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: textColor,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: _supabase
            .from('profiles')
            .stream(primaryKey: ['id'])
            .eq('id', user.id),
        builder: (context, snapshot) {
          final profile = snapshot.data?.firstOrNull;
          final fullName =
              profile?['full_name'] ??
              user.userMetadata?['full_name'] ??
              "User Name";

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── USER HEADER ──────────────────────────────────
                Center(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primary,
                                width: 2,
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 50,
                              backgroundColor: AppColors.primary.withOpacity(
                                0.1,
                              ),
                              child: Icon(
                                Icons.person_rounded,
                                size: 60,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                                border: Border.all(color: bg, width: 3),
                              ),
                              child: const Icon(
                                Icons.camera_alt_rounded,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        fullName,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user.email ?? "user@example.com",
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.darkGrey,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  EditProfileScreen(currentName: fullName),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "Edit Profile",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // ── ACCOUNT SECTION ─────────────────────────────
                Text(
                  "Account",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? Colors.white10 : AppColors.border,
                    ),
                  ),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => OrderHistoryScreen(),
                            ),
                          );
                        },
                        child: ProfileMenuItem(
                          icon: Icons.shopping_bag_outlined,
                          title: "My Orders",
                          subtitle: "View your order history",
                          onTap: () {},
                        ),
                      ),
                      const Divider(height: 1, indent: 60, endIndent: 20),
                      ProfileMenuItem(
                        icon: Icons.favorite_border_rounded,
                        title: "Favorites",
                        subtitle: "Your most loved food items",
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 60, endIndent: 20),
                      ProfileMenuItem(
                        icon: Icons.payment_rounded,
                        title: "Payments",
                        subtitle: "Manage your payment methods",
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // ── ADDRESSES SECTION ───────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Saved Addresses",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: textColor,
                      ),
                    ),
                    TextButton(onPressed: () {}, child: const Text("Add New")),
                  ],
                ),
                const SizedBox(height: 12),
                AddressCard(
                  label: "Home",
                  address: "123, MG Road, Bangalore, Karnataka - 560001",
                  icon: Icons.home_rounded,
                  isDefault: true,
                  onEdit: () {},
                ),
                AddressCard(
                  label: "Work",
                  address: "45, Tech Park, Whitefield, Bangalore - 560066",
                  icon: Icons.work_rounded,
                  onEdit: () {},
                ),

                const SizedBox(height: 32),

                // ── MORE SECTION ────────────────────────────────
                Text(
                  "More",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? Colors.white10 : AppColors.border,
                    ),
                  ),
                  child: Column(
                    children: [
                      ProfileMenuItem(
                        icon: Icons.help_outline_rounded,
                        title: "Help & Support",
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 60, endIndent: 20),
                      ProfileMenuItem(
                        icon: Icons.info_outline_rounded,
                        title: "About Us",
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 60, endIndent: 20),
                      ProfileMenuItem(
                        icon: Icons.logout_rounded,
                        title: "Logout",
                        isDestructive: true,
                        onTap: () => logout(context),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // App Version
                const Center(
                  child: Text(
                    "App Version 1.0.0",
                    style: TextStyle(color: AppColors.grey, fontSize: 12),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}
