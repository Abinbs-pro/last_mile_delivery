import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:user_app/features/food_delivery/screens/food_home_screen.dart';
import 'package:user_app/features/grocery/screens/grocery_home_page.dart';
import 'package:user_app/features/orders/screens/send_package_screen.dart';
import 'package:user_app/features/pickup/screens/pickup_homepage.dart';
import 'package:user_app/grocery_wrapper.dart';

// ─── DATA MODELS ────────────────────────────────────────────────────────────

class ServiceItem {
  final String icon;
  final String label;
  final String subtitle;
  final Color cardColor;
  final Color borderColor;
  final Color labelColor;
  final Color arrowBg;
  final String? badge;
  final Color? badgeColor;
  final Color? badgeText;

  const ServiceItem({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.cardColor,
    required this.borderColor,
    required this.labelColor,
    required this.arrowBg,
    this.badge,
    this.badgeColor,
    this.badgeText,
  });
}

class RecentOrder {
  final String icon;
  final String title;
  final String meta;
  final String status;
  final Color iconBg;
  final Color statusBg;
  final Color statusText;

  const RecentOrder({
    required this.icon,
    required this.title,
    required this.meta,
    required this.status,
    required this.iconBg,
    required this.statusBg,
    required this.statusText,
  });
}

// ─── HOME PAGE ───────────────────────────────────────────────────────────────

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedNav = 0;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _trackController = TextEditingController();

  static const Color _brand = Color(0xFFFF5A2C);
  static const Color _surface = Color(0xFF1A1A1A);
  static const Color _card = Color(0xFF232323);
  static const Color _muted = Color(0xFF888888);

  final List<ServiceItem> _services = const [
    ServiceItem(
      icon: '📦',
      label: 'Send Package',
      subtitle: 'Express & standard',
      cardColor: Color(0xFF1E2A3A),
      borderColor: Color(0xFF2A4060),
      labelColor: Color(0xFF7FB3FF),
      arrowBg: Color(0xFF2A4878),
    ),
    ServiceItem(
      icon: '🍔',
      label: 'Food Delivery',
      subtitle: '200+ restaurants',
      cardColor: Color(0xFF2A1E1A),
      borderColor: Color(0xFF5A2A1A),
      labelColor: Color(0xFFFF8C6A),
      arrowBg: Color(0xFF5A2A1A),
      badge: 'FAST',
      badgeColor: Color(0x33FF5A2C),
      badgeText: Color(0xFFFF8C6A),
    ),
    ServiceItem(
      icon: '🛒',
      label: 'Grocery',
      subtitle: 'Fresh & everyday',
      cardColor: Color(0xFF1A2A1E),
      borderColor: Color(0xFF1A4A2A),
      labelColor: Color(0xFF6ADB8C),
      arrowBg: Color(0xFF1A4A2A),
      badge: 'NEW',
      badgeColor: Color(0xFF1A4A2A),
      badgeText: Color(0xFF6ADB8C),
    ),
    ServiceItem(
      icon: '🏍️',
      label: 'Pickup',
      subtitle: 'Schedule anytime',
      cardColor: Color(0xFF2A2A1A),
      borderColor: Color(0xFF4A401A),
      labelColor: Color(0xFFE8C96A),
      arrowBg: Color(0xFF4A401A),
    ),
  ];

  final List<RecentOrder> _orders = const [
    RecentOrder(
      icon: '📦',
      title: 'Package to Thiruvananthapuram',
      meta: '2.3 kg · Standard · Today, 2:30 PM',
      status: 'In Transit',
      iconBg: Color(0xFF1E2A3A),
      statusBg: Color(0x33FF5A2C),
      statusText: Color(0xFFFF8C6A),
    ),
    RecentOrder(
      icon: '🍔',
      title: 'KFC Bucket Meal',
      meta: '3 items · Food · Yesterday',
      status: 'Delivered',
      iconBg: Color(0xFF2A1E1A),
      statusBg: Color(0xFF1A4A2A),
      statusText: Color(0xFF6ADB8C),
    ),
    RecentOrder(
      icon: '🛒',
      title: 'Weekly Groceries',
      meta: '12 items · Grocery · Today, 4:00 PM',
      status: 'Preparing',
      iconBg: Color(0xFF1A2A1E),
      statusBg: Color(0xFF4A401A),
      statusText: Color(0xFFE8C96A),
    ),
  ];

  final List<Map<String, dynamic>> _navItems = const [
    {'icon': Icons.home_rounded, 'label': 'Home'},
    {'icon': Icons.receipt_long_rounded, 'label': 'Orders'},
    {'icon': Icons.location_on_rounded, 'label': 'Track'},
    {'icon': Icons.account_balance_wallet_rounded, 'label': 'Wallet'},
    {'icon': Icons.person_rounded, 'label': 'Profile'},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _trackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              _buildGreeting(),
              _buildSearchBar(),
              _buildHeroBanner(),
              _buildSectionTitle('Our Services', 'See all'),
              _buildServicesGrid(),
              _buildTrackSection(),
              _buildSectionTitle('Recent Orders', 'View all'),
              _buildRecentOrders(),
              _buildPromoStrip(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─── TOP BAR ────────────────────────────────────────────────────────────────

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                fontFamily: 'Poppins',
              ),
              children: [
                TextSpan(
                  text: 'Quick',
                  style: TextStyle(color: Colors.white),
                ),
                TextSpan(
                  text: 'Mile',
                  style: TextStyle(color: _brand),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF333333)),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              Positioned(
                top: 9,
                right: 9,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: _brand,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF0F0F0F),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── GREETING ───────────────────────────────────────────────────────────────

  Widget _buildGreeting() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Good morning 👋',
            style: TextStyle(fontSize: 13, color: _muted),
          ),
          const SizedBox(height: 4),
          RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                height: 1.25,
                fontFamily: 'Poppins',
                color: Colors.white,
              ),
              children: [
                TextSpan(text: 'Where should we\ndeliver today'),
                TextSpan(
                  text: '?',
                  style: TextStyle(color: _brand),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── SEARCH BAR ─────────────────────────────────────────────────────────────

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF333333)),
        ),
        child: Row(
          children: [
            const Icon(Icons.search_rounded, color: _muted, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _searchController,
                style: const TextStyle(color: Colors.white, fontSize: 15),
                decoration: const InputDecoration(
                  hintText: 'Search services, stores...',
                  hintStyle: TextStyle(color: _muted, fontSize: 15),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                backgroundColor: _brand,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Filter',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── HERO BANNER ────────────────────────────────────────────────────────────

  Widget _buildHeroBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
      child: GestureDetector(
        onTap: () => _showSnack('Offer applied! Use code SWIFT10'),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF5A2C), Color(0xFFFF8C00)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            children: [
              // Background circles
              Positioned(
                right: -20,
                top: -20,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(
                    color: Color(0x14FFFFFF),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                right: 30,
                bottom: -30,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: Color(0x0FFFFFFF),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              // Content
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x33FFFFFF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'LIMITED TIME',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Free delivery on\nyour first order!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Use code SWIFT10 at checkout',
                    style: TextStyle(color: Color(0xD9FFFFFF), fontSize: 13),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () => _showSnack('Offer claimed!'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _brand,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Claim Offer',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              // Emoji
              const Positioned(
                right: 12,
                bottom: 12,
                child: Text('🚀', style: TextStyle(fontSize: 52)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── SECTION TITLE ──────────────────────────────────────────────────────────

  Widget _buildSectionTitle(String title, String action) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'Poppins',
              color: Colors.white,
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: Text(
              action,
              style: const TextStyle(
                fontSize: 12,
                color: _brand,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── SERVICES GRID ──────────────────────────────────────────────────────────

  Widget _buildServicesGrid() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.95,
        ),
        itemCount: _services.length,
        itemBuilder: (context, index) => _buildServiceCard(_services[index]),
      ),
    );
  }

  Widget _buildServiceCard(ServiceItem item) {
    return GestureDetector(
      onTap: () => _handleNavigation(item.label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: item.cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: item.borderColor),
        ),
        child: Stack(
          children: [
            // Badge
            if (item.badge != null)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: item.badgeColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.badge!,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: item.badgeText,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            // Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.icon, style: const TextStyle(fontSize: 28)),
                    const SizedBox(height: 8),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: item.labelColor,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        fontSize: 11,
                        color: _muted,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: item.arrowBg,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 14,
                      color: item.labelColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ─── TRACK SECTION ──────────────────────────────────────────────────────────

  Widget _buildTrackSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF333333)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Track Your Order',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                fontFamily: 'Poppins',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF444444)),
                    ),
                    child: TextField(
                      controller: _trackController,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      decoration: const InputDecoration(
                        hintText: 'Enter tracking ID...',
                        hintStyle: TextStyle(color: _muted, fontSize: 13),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        isDense: true,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    if (_trackController.text.isNotEmpty) {
                      _showSnack('Tracking: ${_trackController.text}');
                    } else {
                      _showSnack('Please enter a tracking ID');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _brand,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Track',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ─── RECENT ORDERS ──────────────────────────────────────────────────────────

  Widget _buildRecentOrders() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
      child: Column(
        children: _orders.map((order) => _buildOrderItem(order)).toList(),
      ),
    );
  }

  Widget _buildOrderItem(RecentOrder order) {
    return GestureDetector(
      onTap: () => _showSnack('Viewing order: ${order.title}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF333333)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: order.iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(order.icon, style: const TextStyle(fontSize: 20)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    order.meta,
                    style: const TextStyle(fontSize: 11, color: _muted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: order.statusBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                order.status,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: order.statusText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── PROMO STRIP ────────────────────────────────────────────────────────────

  Widget _buildPromoStrip() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF333333)),
        ),
        child: Row(
          children: [
            const Text('🎁', style: TextStyle(fontSize: 30)),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Refer & Earn ₹100!',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Invite friends, earn wallet credits',
                    style: TextStyle(fontSize: 11, color: _muted),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => _showSnack('Referral code copied!'),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0x33FF5A2C),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'INVITE',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: _brand,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── BOTTOM NAV ─────────────────────────────────────────────────────────────

  // Widget _buildBottomNav() {
  //   return Container(
  //     decoration: const BoxDecoration(
  //       color: Color(0xF20F0F0F),
  //       border: Border(top: BorderSide(color: Color(0xFF333333))),
  //     ),
  //     child: SafeArea(
  //       top: false,
  //       child: Padding(
  //         padding: const EdgeInsets.symmetric(vertical: 8),
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceAround,
  //           children: List.generate(
  //             _navItems.length,
  //             (index) => _buildNavItem(index),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildNavItem(int index) {
  //   final bool isActive = _selectedNav == index;
  //   return GestureDetector(
  //     onTap: () => setState(() => _selectedNav = index),
  //     child: AnimatedContainer(
  //       duration: const Duration(milliseconds: 180),
  //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           Icon(
  //             _navItems[index]['icon'] as IconData,
  //             color: isActive ? _brand : _muted,
  //             size: isActive ? 25 : 22,
  //           ),
  //           const SizedBox(height: 4),
  //           Text(
  //             _navItems[index]['label'] as String,
  //             style: TextStyle(
  //               fontSize: 10,
  //               fontWeight: FontWeight.w500,
  //               color: isActive ? _brand : _muted,
  //             ),
  //           ),
  //           const SizedBox(height: 2),
  //           AnimatedContainer(
  //             duration: const Duration(milliseconds: 200),
  //             width: isActive ? 4 : 0,
  //             height: isActive ? 4 : 0,
  //             decoration: const BoxDecoration(
  //               color: _brand,
  //               shape: BoxShape.circle,
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // ─── HELPERS ────────────────────────────────────────────────────────────────

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF232323),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleNavigation(String label) {
    switch (label) {
      case 'Send Package':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SendPackageScreen()),
        );
        break;

      case 'Food Delivery':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FoodHomeScreen()),
        );
        break;

      case 'Grocery':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const GroceryApp()),
        );
        break;

      case 'Pickup':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PickupApp()),
        );
        break;

      default:
        _showSnack('Feature not available');
    }
  }
}
