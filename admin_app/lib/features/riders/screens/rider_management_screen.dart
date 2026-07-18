import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/widgets/admin_bottom_nav.dart';

class RiderManagementScreen extends StatelessWidget {
  const RiderManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Rider Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        itemBuilder: (context, index) {
          return _buildRiderCard();
        },
      ),
      bottomNavigationBar: const AdminBottomNav(
        currentIndex: 2,
      ),
    );
  }

  Widget _buildRiderCard() {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withOpacity(0.1),
          child: const Icon(Icons.person, color: AppColors.primary),
        ),
        title: const Text(
          'John Doe',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            const Text('Status: Active'),
            const SizedBox(height: 2),
            Row(
              children: const [
                Icon(Icons.star, size: 14, color: Colors.amber),
                SizedBox(width: 4),
                Text('4.8 (120 deliveries)'),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
