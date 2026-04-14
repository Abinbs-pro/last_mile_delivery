import 'package:flutter/material.dart';
import 'package:user_app/core/constants/colors.dart';

class OrderSuccessScreen extends StatefulWidget {
  final String orderId;
  final String paymentId;
  final double totalAmount;
  final int itemCount;
  final String address;
  final String deliveryTime;

  const OrderSuccessScreen({
    super.key,
    required this.orderId,
    required this.paymentId,
    required this.totalAmount,
    required this.itemCount,
    required this.address,
    required this.deliveryTime,
  });

  @override
  State<OrderSuccessScreen> createState() => _OrderSuccessScreenState();
}

class _OrderSuccessScreenState extends State<OrderSuccessScreen>
    with TickerProviderStateMixin {
  late AnimationController _checkController;
  late AnimationController _contentController;
  late AnimationController _pulseController;

  late Animation<double> _checkScale;
  late Animation<double> _contentFade;
  late Animation<Offset> _contentSlide;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();

    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _contentController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _checkScale = CurvedAnimation(
      parent: _checkController,
      curve: Curves.elasticOut,
    );
    _contentFade = CurvedAnimation(
      parent: _contentController,
      curve: Curves.easeOut,
    );
    _contentSlide =
        Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero).animate(
          CurvedAnimation(parent: _contentController, curve: Curves.easeOut),
        );
    _pulseAnim = Tween<double>(
      begin: 0.95,
      end: 1.05,
    ).animate(_pulseController);

    Future.delayed(
      const Duration(milliseconds: 200),
      () => _checkController.forward(),
    );
    Future.delayed(
      const Duration(milliseconds: 600),
      () => _contentController.forward(),
    );
  }

  @override
  void dispose() {
    _checkController.dispose();
    _contentController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final cardColor = theme.cardColor;
    final isCOD = widget.paymentId == 'COD';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // ── SUCCESS ANIMATION ─────────────────────
                    ScaleTransition(
                      scale: _checkScale,
                      child: _buildSuccessIcon(isDark),
                    ),

                    const SizedBox(height: 24),

                    // ── TITLE ─────────────────────────────────
                    FadeTransition(
                      opacity: _contentFade,
                      child: SlideTransition(
                        position: _contentSlide,
                        child: Column(
                          children: [
                            Text(
                              'Order Confirmed! 🎉',
                              style: TextStyle(
                                color: textColor,
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              isCOD
                                  ? 'Your order has been placed successfully'
                                  : 'Payment successful! Your food is being prepared',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.darkGrey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // ── DELIVERY ETA CARD ─────────────────────
                    FadeTransition(
                      opacity: _contentFade,
                      child: SlideTransition(
                        position: _contentSlide,
                        child: ScaleTransition(
                          scale: _pulseAnim,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.35),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: const Icon(
                                    Icons.delivery_dining_rounded,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Estimated Delivery',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Text(
                                        widget.deliveryTime,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 26,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── ORDER DETAILS ─────────────────────────
                    FadeTransition(
                      opacity: _contentFade,
                      child: SlideTransition(
                        position: _contentSlide,
                        child: _buildDetailsCard(
                          cardColor,
                          isDark,
                          textColor,
                          isCOD,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── TRACKING STEPS ────────────────────────
                    FadeTransition(
                      opacity: _contentFade,
                      child: SlideTransition(
                        position: _contentSlide,
                        child: _buildTrackingSteps(
                          cardColor,
                          isDark,
                          textColor,
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),
                  ],
                ),
              ),
            ),

            // ── BOTTOM BUTTONS ────────────────────────────────
            FadeTransition(
              opacity: _contentFade,
              child: _buildBottomButtons(context, isDark),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessIcon(bool isDark) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer pulse ring
        Container(
          width: 130,
          height: 130,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.success.withOpacity(0.08),
          ),
        ),
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.success.withOpacity(0.15),
          ),
        ),
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.success,
            boxShadow: [
              BoxShadow(
                color: AppColors.success.withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 4,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(Icons.check_rounded, color: Colors.white, size: 36),
        ),
      ],
    );
  }

  Widget _buildDetailsCard(
    Color cardColor,
    bool isDark,
    Color textColor,
    bool isCOD,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDark ? Colors.white10 : AppColors.border),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
      ),
      child: Column(
        children: [
          _detailRow(
            Icons.receipt_outlined,
            'Order ID',
            '#${widget.orderId}',
            textColor,
            valueColor: AppColors.primary,
          ),
          _divider(isDark),
          if (!isCOD) ...[
            _detailRow(
              Icons.verified_outlined,
              'Payment ID',
              widget.paymentId.length > 20
                  ? '${widget.paymentId.substring(0, 20)}...'
                  : widget.paymentId,
              textColor,
              valueColor: AppColors.success,
            ),
            _divider(isDark),
          ],
          _detailRow(
            Icons.payments_outlined,
            isCOD ? 'Payment' : 'Amount Paid',
            isCOD
                ? 'Cash on Delivery'
                : '₹${widget.totalAmount.toStringAsFixed(0)}',
            textColor,
          ),
          _divider(isDark),
          _detailRow(
            Icons.shopping_bag_outlined,
            'Items',
            '${widget.itemCount} item${widget.itemCount > 1 ? 's' : ''}',
            textColor,
          ),
          _divider(isDark),
          _detailRow(
            Icons.location_on_outlined,
            'Deliver to',
            widget.address,
            textColor,
            multiline: true,
          ),
        ],
      ),
    );
  }

  Widget _detailRow(
    IconData icon,
    String label,
    String value,
    Color textColor, {
    Color? valueColor,
    bool multiline = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: multiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.primary, size: 16),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(color: AppColors.darkGrey, fontSize: 13),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: valueColor ?? textColor,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              maxLines: multiline ? 3 : 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider(bool isDark) {
    return Divider(
      color: isDark ? Colors.white10 : AppColors.border,
      height: 1,
    );
  }

  Widget _buildTrackingSteps(Color cardColor, bool isDark, Color textColor) {
    final steps = [
      {
        'icon': Icons.receipt_long_outlined,
        'title': 'Order Received',
        'desc': 'Your order has been confirmed',
        'done': true,
      },
      {
        'icon': Icons.restaurant_outlined,
        'title': 'Preparing',
        'desc': 'Chef is preparing your food',
        'done': false,
      },
      {
        'icon': Icons.delivery_dining_outlined,
        'title': 'On the Way',
        'desc': 'Rider picked up your order',
        'done': false,
      },
      {
        'icon': Icons.home_outlined,
        'title': 'Delivered',
        'desc': 'Enjoy your meal!',
        'done': false,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDark ? Colors.white10 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.track_changes_outlined,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                'Order Tracking',
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...List.generate(steps.length, (i) {
            final step = steps[i];
            final isDone = step['done'] as bool;
            final isLast = i == steps.length - 1;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        gradient: isDone ? AppColors.primaryGradient : null,
                        color: isDone
                            ? null
                            : (isDark ? Colors.white10 : AppColors.lightGrey),
                        shape: BoxShape.circle,
                        boxShadow: isDone
                            ? [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : [],
                      ),
                      child: Icon(
                        step['icon'] as IconData,
                        color: isDone ? Colors.white : AppColors.darkGrey,
                        size: 16,
                      ),
                    ),
                    if (!isLast)
                      Container(
                        width: 2,
                        height: 36,
                        color: isDone
                            ? AppColors.primary.withOpacity(0.3)
                            : AppColors.lightGrey,
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6, bottom: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          step['title'] as String,
                          style: TextStyle(
                            color: isDone ? textColor : AppColors.darkGrey,
                            fontWeight: isDone
                                ? FontWeight.w700
                                : FontWeight.w400,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          step['desc'] as String,
                          style: const TextStyle(
                            color: AppColors.darkGrey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (isDone)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.success,
                      size: 18,
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildBottomButtons(BuildContext context, bool isDark) {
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
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 52,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: () =>
                    Navigator.popUntil(context, (route) => route.isFirst),
                icon: const Icon(
                  Icons.home_outlined,
                  color: Colors.white,
                  size: 18,
                ),
                label: const Text(
                  'Back to Home',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton.icon(
              onPressed: () {
                // TODO: navigate to order history / tracking
              },
              icon: const Icon(Icons.location_searching_outlined, size: 16),
              label: const Text('Track Order'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
