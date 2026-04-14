import 'package:flutter/material.dart';
import 'package:user_app/core/constants/colors.dart';

class OrderConfirmationScreen extends StatefulWidget {
  final double distance;
  final double price;
  final double eta;
  final String pickupAddress;
  final String dropAddress;
  final String packageType;
  final double weight;
  final String description;

  const OrderConfirmationScreen({
    super.key,
    required this.distance,
    required this.price,
    required this.eta,
    required this.pickupAddress,
    required this.dropAddress,
    required this.packageType,
    required this.weight,
    required this.description,
  });

  @override
  State<OrderConfirmationScreen> createState() =>
      _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen>
    with TickerProviderStateMixin {
  late AnimationController _checkController;
  late AnimationController _slideController;
  late Animation<double> _checkScale;
  late Animation<double> _checkOpacity;
  late Animation<Offset> _slideAnim;
  late Animation<double> _fadeAnim;

  // Simulated order ID
  final String _orderId =
      "DLV${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}";
  String _selectedPayment = "UPI";

  @override
  void initState() {
    super.initState();

    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _checkScale = CurvedAnimation(
      parent: _checkController,
      curve: Curves.elasticOut,
    );
    _checkOpacity = CurvedAnimation(
      parent: _checkController,
      curve: Curves.easeIn,
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));
    _fadeAnim = CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    );

    // Staggered entrance
    Future.delayed(const Duration(milliseconds: 100), () {
      _checkController.forward();
    });
    Future.delayed(const Duration(milliseconds: 400), () {
      _slideController.forward();
    });
  }

  @override
  void dispose() {
    _checkController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = theme.scaffoldBackgroundColor;
    final cardColor = theme.cardColor;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final subColor = AppColors.darkGrey;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: Column(
                  children: [
                    // ── SUCCESS BADGE ──────────────────────────────
                    ScaleTransition(
                      scale: _checkScale,
                      child: FadeTransition(
                        opacity: _checkOpacity,
                        child: _buildSuccessBadge(isDark),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── ORDER ID + STATUS ──────────────────────────
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: SlideTransition(
                        position: _slideAnim,
                        child: Column(
                          children: [
                            Text(
                              "Order Placed!",
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: textColor,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Order ID: ",
                                  style: TextStyle(
                                    color: subColor,
                                    fontSize: 13,
                                  ),
                                ),
                                Text(
                                  "#$_orderId",
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── TRACKING STEPPER ───────────────────────────
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: SlideTransition(
                        position: _slideAnim,
                        child: _buildTrackingStepper(
                          cardColor,
                          textColor,
                          subColor,
                          isDark,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── ROUTE CARD ─────────────────────────────────
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: SlideTransition(
                        position: _slideAnim,
                        child: _buildRouteCard(
                          cardColor,
                          textColor,
                          subColor,
                          isDark,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── PACKAGE DETAILS ────────────────────────────
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: SlideTransition(
                        position: _slideAnim,
                        child: _buildPackageDetails(
                          cardColor,
                          textColor,
                          subColor,
                          isDark,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── PRICE BREAKDOWN ────────────────────────────
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: SlideTransition(
                        position: _slideAnim,
                        child: _buildPriceBreakdown(
                          cardColor,
                          textColor,
                          subColor,
                          isDark,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── PAYMENT METHOD ─────────────────────────────
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: SlideTransition(
                        position: _slideAnim,
                        child: _buildPaymentMethod(
                          cardColor,
                          textColor,
                          subColor,
                          isDark,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // ── BOTTOM ACTIONS ─────────────────────────────────────
            FadeTransition(
              opacity: _fadeAnim,
              child: _buildBottomActions(isDark),
            ),
          ],
        ),
      ),
    );
  }

  // ── SUCCESS BADGE ──────────────────────────────────────────
  Widget _buildSuccessBadge(bool isDark) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer glow ring
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary.withOpacity(0.08),
          ),
        ),
        // Inner ring
        Container(
          width: 86,
          height: 86,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.35),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(Icons.check_rounded, color: Colors.white, size: 40),
        ),
      ],
    );
  }

  // ── TRACKING STEPPER ──────────────────────────────────────
  Widget _buildTrackingStepper(
    Color cardColor,
    Color textColor,
    Color subColor,
    bool isDark,
  ) {
    final steps = [
      {'label': 'Order Placed', 'done': true, 'icon': Icons.receipt_outlined},
      {
        'label': 'Finding Rider',
        'done': false,
        'icon': Icons.person_search_outlined,
      },
      {'label': 'Picked Up', 'done': false, 'icon': Icons.inventory_2_outlined},
      {'label': 'Delivered', 'done': false, 'icon': Icons.home_outlined},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: _cardDecoration(cardColor, isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardTitle("Live Tracking", Icons.track_changes_outlined, textColor),
          const SizedBox(height: 16),
          Row(
            children: List.generate(steps.length * 2 - 1, (i) {
              if (i.isOdd) {
                // Connector line
                final leftDone = steps[i ~/ 2]['done'] as bool;
                return Expanded(
                  child: Container(
                    height: 2,
                    decoration: BoxDecoration(
                      gradient: leftDone
                          ? AppColors.primaryGradient
                          : LinearGradient(
                              colors: [
                                AppColors.lightGrey,
                                AppColors.lightGrey,
                              ],
                            ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }
              final step = steps[i ~/ 2];
              final done = step['done'] as bool;
              final isActive = i == 0; // first active step
              return Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: done ? AppColors.primaryGradient : null,
                      color: done
                          ? null
                          : (isDark ? Colors.white10 : AppColors.lightGrey),
                      boxShadow: done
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
                      size: 16,
                      color: done ? Colors.white : subColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    step['label'] as String,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: done ? FontWeight.w700 : FontWeight.w400,
                      color: done ? AppColors.primary : subColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              );
            }),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.warning.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.access_time_rounded,
                  color: AppColors.warning,
                  size: 14,
                ),
                const SizedBox(width: 6),
                Text(
                  "Estimated delivery in ${widget.eta.toStringAsFixed(0)} min",
                  style: const TextStyle(
                    color: AppColors.warning,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── ROUTE CARD ────────────────────────────────────────────
  Widget _buildRouteCard(
    Color cardColor,
    Color textColor,
    Color subColor,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(cardColor, isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardTitle("Route", Icons.route_outlined, textColor),
          const SizedBox(height: 14),
          _routeRow(
            icon: Icons.radio_button_checked,
            iconColor: AppColors.primary,
            label: "Pickup",
            address: widget.pickupAddress,
            textColor: textColor,
            subColor: subColor,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 11),
            child: Container(
              width: 1.5,
              height: 28,
              color: AppColors.lightGrey,
            ),
          ),
          _routeRow(
            icon: Icons.location_on,
            iconColor: AppColors.secondary,
            label: "Drop",
            address: widget.dropAddress,
            textColor: textColor,
            subColor: subColor,
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.06),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.social_distance_outlined,
                  color: AppColors.primary,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  "${widget.distance.toStringAsFixed(2)} km total distance",
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _routeRow({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String address,
    required Color textColor,
    required Color subColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: iconColor, size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: subColor,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                address,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── PACKAGE DETAILS ───────────────────────────────────────
  Widget _buildPackageDetails(
    Color cardColor,
    Color textColor,
    Color subColor,
    bool isDark,
  ) {
    final typeIcon =
        {
          'Documents': Icons.description_outlined,
          'Food': Icons.fastfood_outlined,
          'Fragile': Icons.wine_bar_outlined,
          'Electronics': Icons.devices_outlined,
        }[widget.packageType] ??
        Icons.inventory_2_outlined;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(cardColor, isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardTitle("Package Details", Icons.inventory_2_outlined, textColor),
          const SizedBox(height: 14),
          Row(
            children: [
              // Type badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Icon(typeIcon, color: Colors.white, size: 22),
                    const SizedBox(height: 4),
                    Text(
                      widget.packageType,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _detailRow(
                      Icons.monitor_weight_outlined,
                      "Weight",
                      "${widget.weight} kg",
                      textColor,
                      subColor,
                    ),
                    const SizedBox(height: 8),
                    _detailRow(
                      Icons.notes_outlined,
                      "Description",
                      widget.description,
                      textColor,
                      subColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _detailRow(
    IconData icon,
    String label,
    String value,
    Color textColor,
    Color subColor,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: subColor),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: subColor,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── PRICE BREAKDOWN ───────────────────────────────────────
  Widget _buildPriceBreakdown(
    Color cardColor,
    Color textColor,
    Color subColor,
    bool isDark,
  ) {
    final baseFare = 30.0;
    final distanceFare = widget.distance * 10;
    final weightFare = widget.weight * 5;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(cardColor, isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardTitle("Price Breakdown", Icons.receipt_long_outlined, textColor),
          const SizedBox(height: 14),
          _priceRow("Base Fare", baseFare, textColor, subColor),
          const SizedBox(height: 8),
          _priceRow(
            "Distance (${widget.distance.toStringAsFixed(1)} km × ₹10)",
            distanceFare,
            textColor,
            subColor,
          ),
          const SizedBox(height: 8),
          _priceRow(
            "Weight (${widget.weight} kg × ₹5)",
            weightFare,
            textColor,
            subColor,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: AppColors.border, height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.primaryGradient.createShader(bounds),
                child: Text(
                  "₹${widget.price.toStringAsFixed(0)}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _priceRow(
    String label,
    double amount,
    Color textColor,
    Color subColor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 13, color: subColor)),
        Text(
          "₹${amount.toStringAsFixed(0)}",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ],
    );
  }

  // ── PAYMENT METHOD ────────────────────────────────────────
  Widget _buildPaymentMethod(
    Color cardColor,
    Color textColor,
    Color subColor,
    bool isDark,
  ) {
    final methods = [
      {'label': 'UPI', 'icon': Icons.account_balance_wallet_outlined},
      {'label': 'Card', 'icon': Icons.credit_card_outlined},
      {'label': 'Cash', 'icon': Icons.money_outlined},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(cardColor, isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardTitle("Payment Method", Icons.payment_outlined, textColor),
          const SizedBox(height: 14),
          Row(
            children: methods.map((m) {
              final isSelected = _selectedPayment == m['label'];
              return Expanded(
                child: GestureDetector(
                  onTap: () =>
                      setState(() => _selectedPayment = m['label'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppColors.primaryGradient : null,
                      color: isSelected
                          ? null
                          : (isDark ? Colors.white10 : AppColors.lightGrey),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [],
                    ),
                    child: Column(
                      children: [
                        Icon(
                          m['icon'] as IconData,
                          color: isSelected ? Colors.white : subColor,
                          size: 20,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          m['label'] as String,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.white : subColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ── BOTTOM ACTIONS ────────────────────────────────────────
  Widget _buildBottomActions(bool isDark) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: BoxDecoration(
        color: isDark ? Colors.black : Colors.white,
        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Total + Pay row
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Total Payable",
                    style: TextStyle(fontSize: 11, color: AppColors.darkGrey),
                  ),
                  ShaderMask(
                    shaderCallback: (b) =>
                        AppColors.primaryGradient.createShader(b),
                    child: Text(
                      "₹${widget.price.toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.35),
                          blurRadius: 14,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: handle payment
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        "Pay via $_selectedPayment",
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Cancel button
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close_rounded, size: 16),
              label: const Text("Cancel Order"),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error, width: 1.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── HELPERS ───────────────────────────────────────────────
  BoxDecoration _cardDecoration(Color cardColor, bool isDark) {
    return BoxDecoration(
      color: cardColor,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: isDark ? Colors.white10 : AppColors.border,
        width: 1,
      ),
      boxShadow: isDark
          ? []
          : [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
    );
  }

  Widget _cardTitle(String title, IconData icon, Color textColor) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 18),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
      ],
    );
  }
}
