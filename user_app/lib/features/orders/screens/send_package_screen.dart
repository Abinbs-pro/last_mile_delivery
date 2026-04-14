import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:user_app/features/orders/screens/order_confirmation_screen.dart';

// ─────────────────────────────────────────────
// SEND PACKAGE SCREEN
// ─────────────────────────────────────────────
class SendPackageScreen extends StatefulWidget {
  const SendPackageScreen({super.key});

  @override
  State<SendPackageScreen> createState() => _SendPackageScreenState();
}

class _SendPackageScreenState extends State<SendPackageScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final pickupController = TextEditingController();
  final dropController = TextEditingController();
  final weightController = TextEditingController();
  final descriptionController = TextEditingController();

  String selectedType = "Documents";

  LatLng? pickupLatLng;
  LatLng? dropLatLng;

  double distance = 0;
  double price = 0;
  double eta = 0;

  bool _isCalculating = false;

  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  final Distance distanceCalculator = Distance();

  // Package type configs
  final List<Map<String, dynamic>> packageTypes = [
    {'label': 'Documents', 'icon': Icons.description_outlined},
    {'label': 'Food', 'icon': Icons.fastfood_outlined},
    {'label': 'Fragile', 'icon': Icons.wine_bar_outlined},
    {'label': 'Electronics', 'icon': Icons.devices_outlined},
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _animController.dispose();
    pickupController.dispose();
    dropController.dispose();
    weightController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // ── OPEN MAP PICKER ──────────────────────────────────────
  Future<void> _selectLocation({required bool isPickup}) async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (_) => _MapPickerScreen(
          title: isPickup ? 'Select Pickup' : 'Select Drop',
          initialLocation: isPickup ? pickupLatLng : dropLatLng,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        if (isPickup) {
          pickupLatLng = LatLng(result['lat'], result['lng']);
          pickupController.text = result['address'];
        } else {
          dropLatLng = LatLng(result['lat'], result['lng']);
          dropController.text = result['address'];
        }
        // Reset price if locations change
        price = 0;
      });
    }
  }

  // ── CALCULATE ────────────────────────────────────────────
  Future<void> _calculateAll() async {
    if (!_formKey.currentState!.validate()) return;
    if (pickupLatLng == null || dropLatLng == null) {
      _showSnack("Please select both locations on the map");
      return;
    }

    setState(() => _isCalculating = true);

    await Future.delayed(const Duration(milliseconds: 800)); // UX delay

    final weight = double.tryParse(weightController.text) ?? 0;

    distance = distanceCalculator.as(
      LengthUnit.Kilometer,
      pickupLatLng!,
      dropLatLng!,
    );

    const double baseFare = 30;
    const double perKm = 10;
    const double perKg = 5;

    price = baseFare + (distance * perKm) + (weight * perKg);
    eta = (distance / 30) * 60;

    setState(() => _isCalculating = false);
    _animController.forward(from: 0);
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F14),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 28),
                    _buildRouteCard(),
                    const SizedBox(height: 24),
                    _buildPackageTypeSection(),
                    const SizedBox(height: 24),
                    _buildWeightAndDescription(),
                    const SizedBox(height: 28),
                    if (price > 0) _buildPriceCard(),
                    if (price > 0) const SizedBox(height: 24),
                    _buildActionButton(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── APP BAR ──────────────────────────────────────────────
  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 130,
      pinned: true,
      backgroundColor: const Color(0xFF0F0F14),
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.fromLTRB(20, 0, 0, 16),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Send Package",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
            Text(
              "Fast & secure delivery",
              style: TextStyle(
                color: Colors.white.withOpacity(0.45),
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        background: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1A1A2E), Color(0xFF0F0F14)],
                ),
              ),
            ),
            // Decorative accent
            Positioned(
              right: -30,
              top: -30,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF6C63FF).withOpacity(0.15),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.arrow_back_ios_new,
            size: 16,
            color: Colors.white,
          ),
        ),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  // ── ROUTE CARD ───────────────────────────────────────────
  Widget _buildRouteCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C28),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildLocationField(
            label: "FROM",
            controller: pickupController,
            hint: "Tap to select pickup",
            icon: Icons.radio_button_checked,
            iconColor: const Color(0xFF6C63FF),
            isPickup: true,
            validator: (v) =>
                v == null || v.isEmpty ? "Pickup location required" : null,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                const SizedBox(width: 12),
                Container(
                  width: 1.5,
                  height: 28,
                  color: Colors.white.withOpacity(0.08),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    // Swap locations
                    final tmpText = pickupController.text;
                    final tmpLatLng = pickupLatLng;
                    setState(() {
                      pickupController.text = dropController.text;
                      pickupLatLng = dropLatLng;
                      dropController.text = tmpText;
                      dropLatLng = tmpLatLng;
                      price = 0;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.swap_vert,
                      color: Color(0xFF6C63FF),
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
              ],
            ),
          ),
          _buildLocationField(
            label: "TO",
            controller: dropController,
            hint: "Tap to select drop",
            icon: Icons.location_on,
            iconColor: const Color(0xFFFF6584),
            isPickup: false,
            validator: (v) =>
                v == null || v.isEmpty ? "Drop location required" : null,
          ),
        ],
      ),
    );
  }

  Widget _buildLocationField({
    required String label,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required Color iconColor,
    required bool isPickup,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      onTap: () => _selectLocation(isPickup: isPickup),
      validator: validator,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 4, right: 10),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        labelText: label,
        labelStyle: TextStyle(
          color: Colors.white.withOpacity(0.35),
          fontSize: 10,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w600,
        ),
        hintText: hint,
        hintStyle: TextStyle(
          color: Colors.white.withOpacity(0.25),
          fontSize: 13,
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.04),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: iconColor.withOpacity(0.5)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFFF6584)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFFF6584)),
        ),
        errorStyle: const TextStyle(color: Color(0xFFFF6584), fontSize: 11),
      ),
    );
  }

  // ── PACKAGE TYPE ─────────────────────────────────────────
  Widget _buildPackageTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel("Package Type"),
        const SizedBox(height: 12),
        Row(
          children: packageTypes.map((type) {
            final isSelected = selectedType == type['label'];
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => selectedType = type['label']),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF6C63FF)
                        : const Color(0xFF1C1C28),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF6C63FF)
                          : Colors.white.withOpacity(0.06),
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: const Color(0xFF6C63FF).withOpacity(0.35),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : [],
                  ),
                  child: Column(
                    children: [
                      Icon(
                        type['icon'],
                        color: isSelected
                            ? Colors.white
                            : Colors.white.withOpacity(0.4),
                        size: 20,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        type['label'],
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Colors.white.withOpacity(0.4),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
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
    );
  }

  // ── WEIGHT & DESCRIPTION ─────────────────────────────────
  Widget _buildWeightAndDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel("Weight (kg)"),
        const SizedBox(height: 10),
        _darkTextField(
          controller: weightController,
          hint: "e.g. 2.5",
          keyboardType: TextInputType.number,
          validator: (v) {
            if (v == null || v.isEmpty) return "Weight required";
            if (double.tryParse(v) == null) return "Enter a valid number";
            return null;
          },
        ),
        const SizedBox(height: 20),
        _sectionLabel("Description"),
        const SizedBox(height: 10),
        _darkTextField(
          controller: descriptionController,
          hint: "What's inside? Any special instructions…",
          maxLines: 3,
          validator: (v) =>
              v == null || v.isEmpty ? "Please describe the package" : null,
        ),
      ],
    );
  }

  Widget _darkTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: Colors.white.withOpacity(0.25),
          fontSize: 13,
        ),
        filled: true,
        fillColor: const Color(0xFF1C1C28),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.06)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.06)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFFF6584)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFFF6584)),
        ),
        errorStyle: const TextStyle(color: Color(0xFFFF6584), fontSize: 11),
      ),
    );
  }

  // ── PRICE CARD ───────────────────────────────────────────
  Widget _buildPriceCard() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6C63FF), Color(0xFF8B5CF6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6C63FF).withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(
                  Icons.receipt_long_outlined,
                  color: Colors.white,
                  size: 18,
                ),
                const SizedBox(width: 8),
                const Text(
                  "Delivery Summary",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    selectedType,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                _summaryItem(
                  Icons.route_outlined,
                  "${distance.toStringAsFixed(1)} km",
                  "Distance",
                ),
                _summaryDivider(),
                _summaryItem(
                  Icons.access_time_outlined,
                  "${eta.toStringAsFixed(0)} min",
                  "ETA",
                ),
                _summaryDivider(),
                _summaryItem(
                  Icons.currency_rupee,
                  "₹${price.toStringAsFixed(0)}",
                  "Total",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryItem(IconData icon, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Colors.white.withOpacity(0.7), size: 18),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryDivider() {
    return Container(
      width: 1,
      height: 40,
      color: Colors.white.withOpacity(0.2),
    );
  }

  // ── ACTION BUTTON ─────────────────────────────────────────
  Widget _buildActionButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _isCalculating
            ? null
            : () {
                if (price > 0) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderConfirmationScreen(
                        distance: distance,
                        price: price,
                        eta: eta,
                        pickupAddress: pickupController.text,
                        dropAddress: dropController.text,
                        packageType: selectedType,
                        weight: double.tryParse(weightController.text) ?? 0,
                        description: descriptionController.text,
                      ),
                    ),
                  );
                } else {
                  _calculateAll();
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFF6C63FF).withOpacity(0.5),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          shadowColor: const Color(0xFF6C63FF).withOpacity(0.5),
        ),
        child: _isCalculating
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
                  Text(
                    price > 0 ? "Confirm & Book" : "Calculate & Continue",
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_rounded, size: 18),
                ],
              ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white.withOpacity(0.5),
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
      ),
    );
  }
}

// ─────────────────────────────────────────────
// MAP PICKER SCREEN  ← FIXES THE BUG
// Replaces the broken /pickup and /drop routes
// ─────────────────────────────────────────────
class _MapPickerScreen extends StatefulWidget {
  final String title;
  final LatLng? initialLocation;

  const _MapPickerScreen({required this.title, this.initialLocation});

  @override
  State<_MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<_MapPickerScreen> {
  // Default: India center
  LatLng _pickedLocation = const LatLng(20.5937, 78.9629);
  final MapController _mapController = MapController();
  String _address = "Move the map to pick location";
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialLocation != null) {
      _pickedLocation = widget.initialLocation!;
    }
  }

  /// Reverse geocode using Nominatim (free, no API key)
  Future<void> _reverseGeocode(LatLng latlng) async {
    setState(() => _isLoading = true);
    try {
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse'
        '?lat=${latlng.latitude}&lon=${latlng.longitude}'
        '&format=json&addressdetails=1',
      );
      final response = await http.get(
        url,
        headers: {'User-Agent': 'DeliveryApp/1.0'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _address = data['display_name'] ?? "Unknown location";
        });
      }
    } catch (_) {
      setState(() => _address = "Could not fetch address");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F14),
      body: Stack(
        children: [
          // ── MAP ─────────────────────────────────────────
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _pickedLocation,
              initialZoom: 14,
              onPositionChanged: (camera, hasGesture) {
                if (hasGesture) {
                  setState(() {
                    _pickedLocation = camera.center;
                    _address = "Move the map…";
                  });
                }
              },
              onMapEvent: (event) {
                if (event is MapEventMoveEnd) {
                  _reverseGeocode(_pickedLocation);
                }
              },
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
                subdomains: const ['a', 'b', 'c'],
                userAgentPackageName: 'com.example.app',
              ),
            ],
          ),

          // ── CENTER PIN ──────────────────────────────────
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6C63FF).withOpacity(0.45),
                        blurRadius: 16,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.location_pin,
                    color: Color(0xFF6C63FF),
                    size: 52,
                  ),
                ),
              ],
            ),
          ),

          // ── TOP BAR ─────────────────────────────────────
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1C1C28),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1C1C28),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Text(
                        widget.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── BOTTOM CONFIRM PANEL ─────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF1C1C28),
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(context).padding.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6C63FF).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.location_on,
                          color: Color(0xFF6C63FF),
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _isLoading
                            ? Row(
                                children: [
                                  const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Color(0xFF6C63FF),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Fetching address…",
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.5),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                _address,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _isLoading
                          ? null
                          : () {
                              Navigator.pop(context, {
                                'lat': _pickedLocation.latitude,
                                'lng': _pickedLocation.longitude,
                                'address': _address,
                              });
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C63FF),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        "Confirm ${widget.title.contains('Pickup') ? 'Pickup' : 'Drop'} Location",
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
