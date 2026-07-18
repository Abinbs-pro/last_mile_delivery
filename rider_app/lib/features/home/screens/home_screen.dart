import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rider_app/features/home/providers/orders_provider.dart';
import 'package:rider_app/features/home/services/rider_service.dart';
import 'package:rider_app/features/navigation/screens/navigation_screen.dart';

class RiderHomeScreen extends ConsumerStatefulWidget {
  const RiderHomeScreen({super.key});

  @override
  ConsumerState<RiderHomeScreen> createState() => _RiderHomeScreenState();
}

class _RiderHomeScreenState extends ConsumerState<RiderHomeScreen> {
  final Map<String, bool> _loadingOrders = {};

  void _setLoading(String orderId, bool isLoading) {
    if (mounted) {
      setState(() {
        _loadingOrders[orderId] = isLoading;
      });
    }
  }
  @override
  void initState() {
    super.initState();

    // 🔥 This runs every 5 seconds
    Timer.periodic(const Duration(seconds: 5), (_) {
      RiderService.updateLocation(8.5241, 76.9366);
    });
  }

  Future<void> _handleStatusUpdate(String orderId, String status) async {
    if (_loadingOrders[orderId] == true) return;
    
    _setLoading(orderId, true);
    try {
      await RiderService.updateStatus(orderId, status);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Status updated to ${status.replaceAll('_', ' ')}"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      _setLoading(orderId, false);
    }
  }

  Future<void> _handleAcceptOrder(Map<String, dynamic> order) async {
    final orderId = order['id'].toString();
    if (_loadingOrders[orderId] == true) return;
    
    _setLoading(orderId, true);
    try {
      await RiderService.acceptOrder(orderId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Order Accepted. Navigating to restaurant..."),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );

        // Navigate to navigation screen automatically
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NavigationScreen(order: order),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      _setLoading(orderId, false);
    }
  }

  Future<void> _handleRejectOrder(String orderId) async {
    if (_loadingOrders[orderId] == true) return;

    _setLoading(orderId, true);
    try {
      await RiderService.rejectOrder(orderId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Order Rejected"),
            backgroundColor: Colors.orange,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      _setLoading(orderId, false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ref = this.ref;
    final ordersAsync = ref.watch(orderStreamProvider);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80.0),
        child: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF2B32B2), Color(0xFF1488CC)],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
          ),
          title: const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text(
              "Rider Dashboard",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.white,
              ),
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0, right: 8.0),
              child: IconButton(
                icon: const Icon(Icons.refresh, color: Colors.white),
                onPressed: () {
                  ref.refresh(orderStreamProvider);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text("Refreshing orders..."),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      body: ordersAsync.when(
        data: (orders) {
          if (orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    "No Active Orders",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "You'll see new assignments here.",
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            itemCount: orders.length,
            itemBuilder: (_, i) {
              final order = orders[i];

              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Order Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Order #${order['id'].toString().substring(0, 8)}",
                              style: const TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Location Stepper
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              const Icon(
                                Icons.storefront,
                                color: Colors.orange,
                                size: 22,
                              ),
                              Container(
                                height: 30,
                                width: 2,
                                color: Colors.grey[300],
                              ),
                              const Icon(
                                Icons.location_on,
                                color: Colors.green,
                                size: 22,
                              ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Pickup",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  order['pickup_address'] ?? 'Unknown',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                const Text(
                                  "Drop-off",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  order['delivery_address'] ?? 'Unknown',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Divider(),
                      ),

                      // Action Buttons
                      if (order['status'] == 'pending') ...[
                        const Text(
                          "New Order",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildActionButton(
                                text: "Accept",
                                icon: Icons.check_circle,
                                color: Colors.green,
                                isLoading: _loadingOrders[order['id'].toString()] ?? false,
                                onPressed: () => _handleAcceptOrder(order),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildActionButton(
                                text: "Reject",
                                icon: Icons.cancel,
                                color: Colors.red,
                                isLoading: _loadingOrders[order['id'].toString()] ?? false,
                                onPressed: () => _handleRejectOrder(order['id'].toString()),
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Update Status",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey,
                              ),
                            ),
                            TextButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        NavigationScreen(order: order),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.map,
                                size: 18,
                                color: Colors.blue,
                              ),
                              label: const Text(
                                "Track Order",
                                style: TextStyle(color: Colors.blue),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                                _buildActionButton(
                                  text: "Picked Up",
                                  icon: Icons.inventory_2_outlined,
                                  color: Colors.blue,
                                  isLoading: _loadingOrders[order['id'].toString()] ?? false,
                                  onPressed: () => _handleStatusUpdate(
                                    order['id'].toString(),
                                    'picked_up',
                                  ),
                                ),
                                const SizedBox(width: 10),
                                _buildActionButton(
                                  text: "In Transit",
                                  icon: Icons.local_shipping_outlined,
                                  color: Colors.orange,
                                  isLoading: _loadingOrders[order['id'].toString()] ?? false,
                                  onPressed: () => _handleStatusUpdate(
                                    order['id'].toString(),
                                    'in_transit',
                                  ),
                                ),
                                const SizedBox(width: 10),
                                _buildActionButton(
                                  text: "Delivered",
                                  icon: Icons.check_circle_outline,
                                  color: Colors.green,
                                  isLoading: _loadingOrders[order['id'].toString()] ?? false,
                                  onPressed: () => _handleStatusUpdate(
                                    order['id'].toString(),
                                    'delivered',
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: Color(0xFF1488CC)),
        ),
        error: (e, _) => Center(
          child: Text(
            "An error occurred.\n\n$e",
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String text,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
    bool isLoading = false,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        foregroundColor: color,
        backgroundColor: color.withOpacity(0.1),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      onPressed: isLoading ? null : onPressed,
      icon: isLoading
          ? SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            )
          : Icon(icon, size: 18),
      label: Text(
        isLoading ? "Processing..." : text,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }


}
