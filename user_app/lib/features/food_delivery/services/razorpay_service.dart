import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

/// Razorpay Payment Service

class RazorpayService {
  static const String _razorpayKey = 'rzp_live_ILgsfZCZoFIKMb';

  late Razorpay _razorpay;

  final Function(PaymentSuccessResponse) onSuccess;
  final Function(PaymentFailureResponse) onFailure;
  final Function(ExternalWalletResponse) onExternalWallet;

  RazorpayService({
    required this.onSuccess,
    required this.onFailure,
    required this.onExternalWallet,
  }) {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, onSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, onFailure);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, onExternalWallet);
  }

  /// Opens Razorpay checkout
  /// [amount] in rupees — converted to paise internally
  void openCheckout({
    required double amount,
    required String name,
    required String contact,
    required String email,
    required String description,
    String? orderId, // from your backend Orders API (optional for test)
  }) {
    final options = <String, dynamic>{
      'key': _razorpayKey,
      'amount': (amount * 100).toInt(), // paise
      'currency': 'INR',
      'name': 'FoodRush',
      'description': description,
      'image': 'https://your-logo-url.com/logo.png',
      'retry': {'enabled': true, 'max_count': 3},
      'send_sms_hash': true,
      'prefill': {'contact': contact, 'email': email, 'name': name},
      'theme': {'color': '#2962FF'},
      'modal': {'confirm_close': true, 'animation': true},
    };

    if (orderId != null) {
      options['order_id'] = orderId;
    }

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Razorpay open error: $e');
    }
  }

  void dispose() {
    _razorpay.clear();
  }
}
