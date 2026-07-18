import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:geolocator/geolocator.dart';
import '../providers/cart_provider.dart';
import '../services/razorpay_service.dart';
import 'order_success_screen.dart';
import 'package:user_app/core/constants/colors.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  late RazorpayService _razorpayService;

  // Form fields
  final _nameController = TextEditingController(text: 'Rahul Sharma');
  final _phoneController = TextEditingController(text: '+919876543210');
  final _emailController = TextEditingController(text: 'rahul@email.com');
  final _addressController = TextEditingController(
    text: '123, MG Road, Bangalore - 560001',
  );

  String _selectedDelivery = 'standard'; // standard | express
  String _selectedPayment = 'upi'; // upi | card | cod
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _razorpayService = RazorpayService(
      onSuccess: _handlePaymentSuccess,
      onFailure: _handlePaymentFailure,
      onExternalWallet: _handleExternalWallet,
    );
  }

  @override
  void dispose() {
    _razorpayService.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  // ── RAZORPAY HANDLERS ─────────────────────────────────────
  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    final cart = context.read<CartProvider>();
    final orderId =
        'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => OrderSuccessScreen(
          orderId: orderId,
          paymentId: response.paymentId ?? 'N/A',
          totalAmount: cart.total,
          itemCount: cart.itemCount,
          address: _addressController.text,
          deliveryTime: _selectedDelivery == 'express'
              ? '20-30 min'
              : '40-50 min',
        ),
      ),
      (route) => route.isFirst,
    );

    cart.clearCart();
  }

  void _handlePaymentFailure(PaymentFailureResponse response) {
    setState(() => _isProcessing = false);
    _showErrorSheet(response.message ?? 'Payment failed. Please try again.');
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    setState(() => _isProcessing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('External wallet selected: ${response.walletName}'),
        backgroundColor: AppColors.warning,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _initiatePayment(CartProvider cart) async {
    setState(() => _isProcessing = true);

    try {
      final client = Supabase.instance.client;
      final user = client.auth.currentUser;

      if (user == null) throw Exception("User not logged in");

      final expressExtra = _selectedDelivery == 'express' ? 30.0 : 0.0;
      final total = cart.total + expressExtra;

      // ── FIND NEAREST ACTIVE RIDER ────────────────────────
      String? nearestRiderId;
      try {
        final activeRiders = await client
            .from('rider_locations')
            .select()
            .eq('is_active', true);

        if (activeRiders.isNotEmpty) {
          double minDistance = double.infinity;
          final restaurantLat = cart.cartList.isNotEmpty 
              ? cart.cartList.first.food.restaurantLat 
              : 8.5241;
          final restaurantLng = cart.cartList.isNotEmpty 
              ? cart.cartList.first.food.restaurantLng 
              : 76.9366;

          for (var rider in activeRiders) {
            final riderLat = (rider['latitude'] as num).toDouble();
            final riderLng = (rider['longitude'] as num).toDouble();

            final distance = Geolocator.distanceBetween(
              restaurantLat,
              restaurantLng,
              riderLat,
              riderLng,
            );

            if (distance < minDistance) {
              minDistance = distance;
              nearestRiderId = rider['rider_id']?.toString();
            }
          }
        }
      } catch (e) {
        print("Failed to find nearest rider: $e");
      }

      final deliveryAddress = _addressController.text.trim().isNotEmpty
          ? _addressController.text.trim()
          : "Customer Address";

      final response = await client
          .from('orders')
          .insert({
            'order_number': 'ORD_${DateTime.now().millisecondsSinceEpoch}',
            'user_id': user.id,
            'rider_id': nearestRiderId,

            'pickup_address': cart.cartList.isNotEmpty 
                ? cart.cartList.first.food.restaurantName 
                : 'Restaurant ABC',
            'pickup_lat': cart.cartList.isNotEmpty 
                ? cart.cartList.first.food.restaurantLat 
                : 8.5241,
            'pickup_lng': cart.cartList.isNotEmpty 
                ? cart.cartList.first.food.restaurantLng 
                : 76.9366,

            'delivery_address': deliveryAddress,
            'delivery_lat': 8.5000,
            'delivery_lng': 76.9500,

            'subtotal': cart.total,
            'delivery_fee': expressExtra,
            'total': total,

            'payment_method': _selectedPayment == 'cod' ? 'cash' : 'card',
            'payment_status': _selectedPayment == 'cod' ? 'pending' : 'paid',

            'status': 'pending',
            'is_request_sent': nearestRiderId != null,
          })
          .select()
          .single();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OrderSuccessScreen(
            orderId: response['id'],
            paymentId: _selectedPayment == 'cod' ? 'COD' : 'ONLINE',
            totalAmount: total,
            itemCount: cart.items.length,
            address: deliveryAddress,
            deliveryTime: "30 mins",
          ),
        ),
      );
      print("✅ INSERT SUCCESS: $response");
    } catch (e) {
      print("ORDER ERROR: $e");
    }

    setState(() => _isProcessing = false);
  }

  void _handleCOD(CartProvider cart) {
    final orderId =
        'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => OrderSuccessScreen(
          orderId: orderId,
          paymentId: 'COD',
          totalAmount: cart.total,
          itemCount: cart.itemCount,
          address: _addressController.text,
          deliveryTime: _selectedDelivery == 'express'
              ? '20-30 min'
              : '40-50 min',
        ),
      ),
      (route) => route.isFirst,
    );
    cart.clearCart();
  }

  void _showErrorSheet(String message) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                color: AppColors.error,
                size: 28,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Payment Failed',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.darkGrey, fontSize: 14),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Try Again',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final cardColor = theme.cardColor;
    final expressExtra = 30.0;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
        backgroundColor: isDark ? Colors.black : AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // ── DELIVERY ADDRESS ─────────────────────────
                _buildSection(
                  icon: Icons.location_on_outlined,
                  title: 'Delivery Address',
                  cardColor: cardColor,
                  isDark: isDark,
                  child: Column(
                    children: [
                      _inputField(
                        context,
                        controller: _addressController,
                        label: 'Full Address',
                        icon: Icons.home_outlined,
                        isDark: isDark,
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // ── CONTACT INFO ─────────────────────────────
                _buildSection(
                  icon: Icons.person_outline_rounded,
                  title: 'Contact Details',
                  cardColor: cardColor,
                  isDark: isDark,
                  child: Column(
                    children: [
                      _inputField(
                        context,
                        controller: _nameController,
                        label: 'Full Name',
                        icon: Icons.badge_outlined,
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                      _inputField(
                        context,
                        controller: _phoneController,
                        label: 'Phone Number',
                        icon: Icons.phone_outlined,
                        isDark: isDark,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 10),
                      _inputField(
                        context,
                        controller: _emailController,
                        label: 'Email (for receipt)',
                        icon: Icons.email_outlined,
                        isDark: isDark,
                        keyboardType: TextInputType.emailAddress,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // ── DELIVERY TYPE ─────────────────────────────
                _buildSection(
                  icon: Icons.delivery_dining_outlined,
                  title: 'Delivery Type',
                  cardColor: cardColor,
                  isDark: isDark,
                  child: Column(
                    children: [
                      _deliveryOption(
                        value: 'standard',
                        title: 'Standard Delivery',
                        subtitle: '40-50 min',
                        price: 'Included',
                        icon: Icons.delivery_dining_outlined,
                        isDark: isDark,
                        textColor: textColor,
                      ),
                      const SizedBox(height: 10),
                      _deliveryOption(
                        value: 'express',
                        title: 'Express Delivery',
                        subtitle: '20-30 min',
                        price: '+₹${expressExtra.toStringAsFixed(0)}',
                        icon: Icons.electric_bike_outlined,
                        isDark: isDark,
                        textColor: textColor,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // ── PAYMENT METHOD ────────────────────────────
                _buildSection(
                  icon: Icons.payment_outlined,
                  title: 'Payment Method',
                  cardColor: cardColor,
                  isDark: isDark,
                  child: Column(
                    children: [
                      _paymentOption(
                        value: 'upi',
                        title: 'UPI / Wallet',
                        subtitle: 'GPay, PhonePe, Paytm & more',
                        icon: Icons.account_balance_wallet_outlined,
                        isDark: isDark,
                        textColor: textColor,
                      ),
                      const SizedBox(height: 10),
                      _paymentOption(
                        value: 'card',
                        title: 'Credit / Debit Card',
                        subtitle: 'Visa, Mastercard, Rupay',
                        icon: Icons.credit_card_outlined,
                        isDark: isDark,
                        textColor: textColor,
                      ),
                      const SizedBox(height: 10),
                      _paymentOption(
                        value: 'cod',
                        title: 'Cash on Delivery',
                        subtitle: 'Pay when food arrives',
                        icon: Icons.money_outlined,
                        isDark: isDark,
                        textColor: textColor,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // ── ORDER SUMMARY ─────────────────────────────
                _buildSection(
                  icon: Icons.receipt_long_outlined,
                  title: 'Order Summary',
                  cardColor: cardColor,
                  isDark: isDark,
                  child: Column(
                    children: [
                      ...cart.cartList.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'x${item.quantity}',
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item.food.name,
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              Text(
                                '₹${item.totalPrice.toStringAsFixed(0)}',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(
                        color: isDark ? Colors.white12 : AppColors.border,
                      ),
                      _summaryRow(
                        'Subtotal',
                        '₹${cart.subtotal.toStringAsFixed(0)}',
                        textColor,
                      ),
                      const SizedBox(height: 4),
                      _summaryRow(
                        'Delivery',
                        cart.isFreeDelivery
                            ? 'FREE'
                            : '₹${(cart.deliveryFee + (_selectedDelivery == 'express' ? expressExtra : 0)).toStringAsFixed(0)}',
                        cart.isFreeDelivery ? AppColors.success : textColor,
                      ),
                      const SizedBox(height: 4),
                      _summaryRow(
                        'Taxes (5%)',
                        '₹${cart.taxes.toStringAsFixed(0)}',
                        textColor,
                      ),
                      Divider(
                        color: isDark ? Colors.white12 : AppColors.border,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                          ShaderMask(
                            shaderCallback: (b) =>
                                AppColors.primaryGradient.createShader(b),
                            child: Text(
                              '₹${(cart.total + (_selectedDelivery == 'express' ? expressExtra : 0)).toStringAsFixed(0)}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),

          // ── PAY BUTTON ────────────────────────────────────
          _buildPayButton(cart, isDark),
        ],
      ),
    );
  }

  Widget _buildSection({
    required IconData icon,
    required String title,
    required Color cardColor,
    required bool isDark,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white10 : AppColors.border),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : AppColors.lightText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _inputField(
    BuildContext context, {
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isDark,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: TextStyle(
        color: isDark ? Colors.white : AppColors.lightText,
        fontSize: 14,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.darkGrey, fontSize: 12),
        prefixIcon: Icon(icon, color: AppColors.primary, size: 18),
        filled: true,
        fillColor: isDark
            ? Colors.white.withOpacity(0.05)
            : AppColors.lightBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark ? Colors.white12 : AppColors.border,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }

  Widget _deliveryOption({
    required String value,
    required String title,
    required String subtitle,
    required String price,
    required IconData icon,
    required bool isDark,
    required Color textColor,
  }) {
    final isSelected = _selectedDelivery == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedDelivery = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                color: isSelected ? null : AppColors.lightGrey,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : AppColors.icon,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.darkGrey,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              price,
              style: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.darkGrey,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.darkGrey,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentOption({
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isDark,
    required Color textColor,
  }) {
    final isSelected = _selectedPayment == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                color: isSelected ? null : AppColors.lightGrey,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : AppColors.icon,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.darkGrey,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected && value != 'cod')
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Secure',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            const SizedBox(width: 8),
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.darkGrey,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.darkGrey, fontSize: 13),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildPayButton(CartProvider cart, bool isDark) {
    final expressExtra = _selectedDelivery == 'express' ? 30.0 : 0.0;
    final total = cart.total + expressExtra;

    String buttonLabel;
    if (_isProcessing) {
      buttonLabel = 'Processing...';
    } else if (_selectedPayment == 'cod') {
      buttonLabel = 'Place Order (COD)';
    } else {
      buttonLabel = 'Pay ₹${total.toStringAsFixed(0)} via Razorpay';
    }

    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: isDark ? Colors.black : Colors.white,
        border: const Border(top: BorderSide(color: AppColors.border)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: _selectedPayment == 'cod'
                ? AppColors.deliveryGradient
                : AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.35),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: _isProcessing ? null : () => _initiatePayment(cart),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: _isProcessing
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _selectedPayment == 'cod'
                            ? Icons.money_outlined
                            : Icons.lock_outlined,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        buttonLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
