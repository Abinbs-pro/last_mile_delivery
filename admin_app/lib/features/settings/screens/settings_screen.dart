import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/colors.dart';
import '../../../core/widgets/admin_bottom_nav.dart';
import '../../auth/providers/auth_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSettingsGroup('Profile', [
            _buildSettingsItem(Icons.person_outline, 'Edit Profile'),
            _buildSettingsItem(Icons.notifications_none, 'Notifications'),
          ]),
          const SizedBox(height: 24),
          _buildSettingsGroup('System', [
            _buildSettingsItem(Icons.language, 'Language'),
            _buildSettingsItem(Icons.dark_mode_outlined, 'Appearance'),
          ]),
          const SizedBox(height: 24),
          _buildSettingsGroup('Support', [
            _buildSettingsItem(Icons.help_outline, 'Help & FAQ'),
            _buildSettingsItem(Icons.info_outline, 'About Us'),
          ]),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () async {
              await ref.read(authProvider.notifier).signOut();
              try {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('isLoggedIn', false);
              } catch (_) {}
              if (context.mounted) {
                Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade50,
              foregroundColor: Colors.red,
              elevation: 0,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
      bottomNavigationBar: const AdminBottomNav(
        currentIndex: 3,
      ),
    );
  }

  Widget _buildSettingsGroup(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
        ),
        Card(
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: () {},
    );
  }
}
