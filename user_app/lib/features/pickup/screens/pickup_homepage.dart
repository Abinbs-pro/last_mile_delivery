import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

class PickupApp extends StatelessWidget {
  const PickupApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SwiftGo Pickup',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        fontFamily: 'Poppins',
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFB800),
          surface: Color(0xFF1A1A1A),
        ),
      ),
      home: const PickupPage(),
    );
  }
}

// ─── CONSTANTS ───────────────────────────────────────────────────────────────
const Color kBrand = Color(0xFFFFB800);
const Color kBrandDark = Color(0xFFE6A500);
const Color kDark = Color(0xFF0F0F0F);
const Color kSurface = Color(0xFF1A1A1A);
const Color kCard = Color(0xFF232323);
const Color kBorder = Color(0xFF2E2E2E);
const Color kMuted = Color(0xFF888888);
const Color kGreen = Color(0xFF22C55E);
const Color kRed = Color(0xFFEF4444);
const Color kBlue = Color(0xFF3B82F6);

// ─── MODELS ──────────────────────────────────────────────────────────────────

enum PackageSize { small, medium, large, xlarge }

enum VehicleType { bike, auto, car, truck }

enum PickupStatus {
  scheduled,
  assigned,
  enroute,
  arrived,
  completed,
  cancelled,
}

class PickupOrder {
  final String id;
  final String pickupAddress;
  final String dropAddress;
  final String pickupName;
  final String dropName;
  final String pickupPhone;
  final String dropPhone;
  final PackageSize packageSize;
  final VehicleType vehicle;
  final PickupStatus status;
  final double price;
  final String time;
  final String date;
  final String? riderName;
  final String? riderPhone;
  final double? riderRating;
  final String? eta;

  const PickupOrder({
    required this.id,
    required this.pickupAddress,
    required this.dropAddress,
    required this.pickupName,
    required this.dropName,
    required this.pickupPhone,
    required this.dropPhone,
    required this.packageSize,
    required this.vehicle,
    required this.status,
    required this.price,
    required this.time,
    required this.date,
    this.riderName,
    this.riderPhone,
    this.riderRating,
    this.eta,
  });
}

class VehicleOption {
  final VehicleType type;
  final String icon;
  final String label;
  final String subtitle;
  final String eta;
  final double basePrice;

  const VehicleOption({
    required this.type,
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.eta,
    required this.basePrice,
  });
}

class PackageSizeOption {
  final PackageSize size;
  final String icon;
  final String label;
  final String description;
  final String weight;

  const PackageSizeOption({
    required this.size,
    required this.icon,
    required this.label,
    required this.description,
    required this.weight,
  });
}

// ─── SAMPLE DATA ─────────────────────────────────────────────────────────────

final List<VehicleOption> vehicleOptions = const [
  VehicleOption(
    type: VehicleType.bike,
    icon: '🏍️',
    label: 'Bike',
    subtitle: 'Small packages',
    eta: '10-15 min',
    basePrice: 40,
  ),
  VehicleOption(
    type: VehicleType.auto,
    icon: '🛺',
    label: 'Auto',
    subtitle: 'Medium packages',
    eta: '12-18 min',
    basePrice: 70,
  ),
  VehicleOption(
    type: VehicleType.car,
    icon: '🚗',
    label: 'Car',
    subtitle: 'Large packages',
    eta: '15-20 min',
    basePrice: 120,
  ),
  VehicleOption(
    type: VehicleType.truck,
    icon: '🚚',
    label: 'Truck',
    subtitle: 'Heavy cargo',
    eta: '20-30 min',
    basePrice: 250,
  ),
];

final List<PackageSizeOption> packageSizes = const [
  PackageSizeOption(
    size: PackageSize.small,
    icon: '📦',
    label: 'Small',
    description: 'Envelope, docs',
    weight: 'Up to 1 kg',
  ),
  PackageSizeOption(
    size: PackageSize.medium,
    icon: '🗃️',
    label: 'Medium',
    description: 'Shoe box size',
    weight: '1 – 5 kg',
  ),
  PackageSizeOption(
    size: PackageSize.large,
    icon: '📫',
    label: 'Large',
    description: 'Suitcase size',
    weight: '5 – 20 kg',
  ),
  PackageSizeOption(
    size: PackageSize.xlarge,
    icon: '🏗️',
    label: 'X-Large',
    description: 'Furniture / bulk',
    weight: '20+ kg',
  ),
];

final List<PickupOrder> sampleOrders = const [
  PickupOrder(
    id: 'PK2024001',
    pickupAddress: '12, MG Road, Kollam, Kerala 691001',
    dropAddress: '45, Beach Road, Thiruvananthapuram, Kerala 695001',
    pickupName: 'Arun Kumar',
    dropName: 'Priya Nair',
    pickupPhone: '+91 94471 23456',
    dropPhone: '+91 98765 43210',
    packageSize: PackageSize.medium,
    vehicle: VehicleType.bike,
    status: PickupStatus.enroute,
    price: 89,
    time: '2:30 PM',
    date: 'Today',
    riderName: 'Rahul Menon',
    riderPhone: '+91 91234 56789',
    riderRating: 4.8,
    eta: '8 min',
  ),
  PickupOrder(
    id: 'PK2024002',
    pickupAddress: '7, Chinnakada, Kollam, Kerala 691001',
    dropAddress: '88, Kazhakuttom, Thiruvananthapuram, Kerala 695582',
    pickupName: 'Sreeja Thomas',
    dropName: 'Vishnu Das',
    pickupPhone: '+91 97123 88901',
    dropPhone: '+91 90087 65432',
    packageSize: PackageSize.large,
    vehicle: VehicleType.auto,
    status: PickupStatus.completed,
    price: 145,
    time: '11:00 AM',
    date: 'Yesterday',
  ),
  PickupOrder(
    id: 'PK2024003',
    pickupAddress: '3, Paravur Road, Kollam, Kerala 691301',
    dropAddress: '22, Attingal, Thiruvananthapuram, Kerala 695101',
    pickupName: 'Mohammed Rafi',
    dropName: 'Deepa Mohan',
    pickupPhone: '+91 93456 12345',
    dropPhone: '+91 99876 11234',
    packageSize: PackageSize.small,
    vehicle: VehicleType.bike,
    status: PickupStatus.scheduled,
    price: 55,
    time: '5:00 PM',
    date: 'Today',
    eta: 'Scheduled',
  ),
];

// ─── PICKUP PAGE ─────────────────────────────────────────────────────────────

class PickupPage extends StatefulWidget {
  const PickupPage({super.key});
  @override
  State<PickupPage> createState() => _PickupPageState();
}

class _PickupPageState extends State<PickupPage> with TickerProviderStateMixin {
  int _tab = 0; // 0 = Book, 1 = My Orders, 2 = Track Live

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 0);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() => _tab = _tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kDark,
      body: Column(
        children: [
          _buildHeader(),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [BookPickupTab(), MyOrdersTab(), TrackLiveTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A1500), Color(0xFF0F0F0F)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: kSurface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kBorder),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pickup Service',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        color: kBrand,
                        size: 12,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        'Kollam, Kerala',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Stack(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: kSurface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: kBorder),
                    ),
                    child: const Icon(
                      Icons.notifications_outlined,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: kBrand,
                        shape: BoxShape.circle,
                        border: Border.all(color: kDark, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    final tabs = ['Book Pickup', 'My Orders', 'Track Live'];
    return Container(
      color: kSurface,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Row(
        children: List.generate(3, (i) {
          final active = _tab == i;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                _tabController.animateTo(i);
                setState(() => _tab = i);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: active ? kBrand : Colors.transparent,
                      width: 2.5,
                    ),
                  ),
                ),
                child: Text(
                  tabs[i],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                    color: active ? kBrand : kMuted,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─── TAB 1: BOOK PICKUP ──────────────────────────────────────────────────────

class BookPickupTab extends StatefulWidget {
  const BookPickupTab({super.key});
  @override
  State<BookPickupTab> createState() => _BookPickupTabState();
}

class _BookPickupTabState extends State<BookPickupTab> {
  final _pickupCtrl = TextEditingController(text: '12, MG Road, Kollam');
  final _dropCtrl = TextEditingController(
    text: '45, Beach Road, Thiruvananthapuram',
  );
  final _senderCtrl = TextEditingController(text: 'Arun Kumar');
  final _senderPhone = TextEditingController(text: '+91 94471 23456');
  final _receiverCtrl = TextEditingController(text: 'Priya Nair');
  final _receiverPhone = TextEditingController(text: '+91 98765 43210');
  final _noteCtrl = TextEditingController();

  PackageSize _selectedSize = PackageSize.small;
  VehicleType _selectedVehicle = VehicleType.bike;
  bool _fragile = false;
  bool _scheduledPickup = false;
  TimeOfDay _scheduledTime = const TimeOfDay(hour: 14, minute: 0);
  int _step = 0; // 0=address, 1=package, 2=vehicle, 3=confirm

  double get _estimatedPrice {
    final vehicle = vehicleOptions.firstWhere(
      (v) => v.type == _selectedVehicle,
    );
    double base = vehicle.basePrice;
    switch (_selectedSize) {
      case PackageSize.medium:
        base *= 1.3;
        break;
      case PackageSize.large:
        base *= 1.8;
        break;
      case PackageSize.xlarge:
        base *= 3.0;
        break;
      default:
        break;
    }
    if (_fragile) base += 20;
    return base;
  }

  @override
  void dispose() {
    _pickupCtrl.dispose();
    _dropCtrl.dispose();
    _senderCtrl.dispose();
    _senderPhone.dispose();
    _receiverCtrl.dispose();
    _receiverPhone.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStepIndicator(),
          const SizedBox(height: 20),
          if (_step == 0) _buildAddressStep(),
          if (_step == 1) _buildPackageStep(),
          if (_step == 2) _buildVehicleStep(),
          if (_step == 3) _buildConfirmStep(),
          const SizedBox(height: 20),
          _buildActionButtons(),
        ],
      ),
    );
  }

  // ── Step Indicator ──
  Widget _buildStepIndicator() {
    final steps = ['Address', 'Package', 'Vehicle', 'Confirm'];
    return Row(
      children: List.generate(steps.length, (i) {
        final done = i < _step;
        final active = i == _step;
        return Expanded(
          child: Row(
            children: [
              Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: done ? kGreen : (active ? kBrand : kCard),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: done ? kGreen : (active ? kBrand : kBorder),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: done
                          ? const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 16,
                            )
                          : Text(
                              '${i + 1}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: active ? Colors.black : kMuted,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    steps[i],
                    style: TextStyle(
                      fontSize: 10,
                      color: active ? kBrand : (done ? kGreen : kMuted),
                      fontWeight: active || done
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ),
              if (i < steps.length - 1)
                Expanded(
                  child: Container(
                    height: 2,
                    margin: const EdgeInsets.only(bottom: 20),
                    color: done ? kGreen : kBorder,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }

  // ── Step 0: Address ──
  Widget _buildAddressStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader('📍', 'Pickup & Drop Locations'),
        const SizedBox(height: 14),
        // Address card
        Container(
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: kBorder),
          ),
          child: Column(
            children: [
              _addressRow(
                icon: Icons.radio_button_checked_rounded,
                iconColor: kGreen,
                hint: 'Pickup address',
                controller: _pickupCtrl,
                label: 'FROM',
              ),
              Container(
                height: 1,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                color: kBorder,
              ),
              // Swap button
              Row(
                children: [
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () {
                      final tmp = _pickupCtrl.text;
                      setState(() {
                        _pickupCtrl.text = _dropCtrl.text;
                        _dropCtrl.text = tmp;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: kBrand.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: kBrand.withOpacity(0.4)),
                      ),
                      child: const Icon(
                        Icons.swap_vert_rounded,
                        color: kBrand,
                        size: 18,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      color: kBorder,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    margin: const EdgeInsets.only(right: 16),
                    decoration: BoxDecoration(
                      color: kBrand.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Swap',
                      style: TextStyle(
                        fontSize: 11,
                        color: kBrand,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                height: 1,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                color: kBorder,
              ),
              _addressRow(
                icon: Icons.location_on_rounded,
                iconColor: kRed,
                hint: 'Drop address',
                controller: _dropCtrl,
                label: 'TO',
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Sender info
        _sectionHeader('👤', 'Sender Details'),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _inputField(
                'Sender name',
                _senderCtrl,
                Icons.person_outline_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _inputField(
                'Phone',
                _senderPhone,
                Icons.phone_outlined,
                keyboard: TextInputType.phone,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _sectionHeader('👥', 'Receiver Details'),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _inputField(
                'Receiver name',
                _receiverCtrl,
                Icons.person_outline_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _inputField(
                'Phone',
                _receiverPhone,
                Icons.phone_outlined,
                keyboard: TextInputType.phone,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Schedule
        _buildScheduleToggle(),
      ],
    );
  }

  Widget _addressRow({
    required IconData icon,
    required Color iconColor,
    required String hint,
    required TextEditingController controller,
    required String label,
  }) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 9,
                    color: kMuted,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                TextField(
                  controller: controller,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: const TextStyle(color: kMuted, fontSize: 13),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.my_location_rounded, color: kMuted, size: 18),
        ],
      ),
    );
  }

  Widget _buildScheduleToggle() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.schedule_rounded, color: kBrand, size: 20),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Schedule Pickup',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Pick a time for later',
                      style: TextStyle(fontSize: 11, color: kMuted),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _scheduledPickup,
                onChanged: (v) => setState(() => _scheduledPickup = v),
                activeColor: kBrand,
              ),
            ],
          ),
          if (_scheduledPickup) ...[
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: _scheduledTime,
                  builder: (ctx, child) => Theme(
                    data: ThemeData.dark().copyWith(
                      colorScheme: const ColorScheme.dark(primary: kBrand),
                    ),
                    child: child!,
                  ),
                );
                if (picked != null) setState(() => _scheduledTime = picked);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: kBrand.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: kBrand.withOpacity(0.4)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      color: kBrand,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _scheduledTime.format(context),
                      style: const TextStyle(
                        color: kBrand,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'Tap to change',
                      style: TextStyle(color: kMuted, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ── Step 1: Package ──
  Widget _buildPackageStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader('📦', 'Package Details'),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.5,
          ),
          itemCount: packageSizes.length,
          itemBuilder: (ctx, i) {
            final opt = packageSizes[i];
            final sel = _selectedSize == opt.size;
            return GestureDetector(
              onTap: () => setState(() => _selectedSize = opt.size),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: sel ? kBrand.withOpacity(0.15) : kCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: sel ? kBrand : kBorder,
                    width: sel ? 2 : 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(opt.icon, style: const TextStyle(fontSize: 20)),
                        const Spacer(),
                        if (sel)
                          const Icon(
                            Icons.check_circle_rounded,
                            color: kBrand,
                            size: 18,
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      opt.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: sel ? kBrand : Colors.white,
                      ),
                    ),
                    Text(
                      opt.description,
                      style: const TextStyle(fontSize: 10, color: kMuted),
                    ),
                    Text(
                      opt.weight,
                      style: const TextStyle(fontSize: 10, color: kMuted),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        // Fragile toggle
        GestureDetector(
          onTap: () => setState(() => _fragile = !_fragile),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _fragile ? const Color(0xFF2A1A0A) : kCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _fragile ? kBrand.withOpacity(0.6) : kBorder,
              ),
            ),
            child: Row(
              children: [
                const Text('⚠️', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Fragile Item',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Extra care + ₹20 handling charge',
                        style: TextStyle(fontSize: 11, color: kMuted),
                      ),
                    ],
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _fragile ? kBrand : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: _fragile ? kBrand : kBorder),
                  ),
                  child: _fragile
                      ? const Icon(
                          Icons.check_rounded,
                          color: Colors.black,
                          size: 14,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Note
        _sectionHeader('📝', 'Delivery Instructions (Optional)'),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: kBorder),
          ),
          child: TextField(
            controller: _noteCtrl,
            maxLines: 3,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: const InputDecoration(
              hintText: 'e.g., Call before delivery, leave at door...',
              hintStyle: TextStyle(color: kMuted, fontSize: 13),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(14),
            ),
          ),
        ),
      ],
    );
  }

  // ── Step 2: Vehicle ──
  Widget _buildVehicleStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader('🚗', 'Choose Vehicle'),
        const SizedBox(height: 14),
        ...vehicleOptions.map((v) {
          final sel = _selectedVehicle == v.type;
          final price =
              v.basePrice *
                  (_selectedSize == PackageSize.medium
                      ? 1.3
                      : _selectedSize == PackageSize.large
                      ? 1.8
                      : _selectedSize == PackageSize.xlarge
                      ? 3.0
                      : 1.0) +
              (_fragile ? 20 : 0);
          return GestureDetector(
            onTap: () => setState(() => _selectedVehicle = v.type),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: sel ? kBrand.withOpacity(0.12) : kCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: sel ? kBrand : kBorder,
                  width: sel ? 2 : 1,
                ),
              ),
              child: Row(
                children: [
                  Text(v.icon, style: const TextStyle(fontSize: 30)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          v.label,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: sel ? kBrand : Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          v.subtitle,
                          style: const TextStyle(fontSize: 12, color: kMuted),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.access_time_rounded,
                              color: kMuted,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              v.eta,
                              style: const TextStyle(
                                fontSize: 11,
                                color: kMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '₹${price.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: sel ? kBrand : Colors.white,
                        ),
                      ),
                      if (sel)
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: kBrand,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Selected',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  // ── Step 3: Confirm ──
  Widget _buildConfirmStep() {
    final vehicle = vehicleOptions.firstWhere(
      (v) => v.type == _selectedVehicle,
    );
    final pkg = packageSizes.firstWhere((p) => p.size == _selectedSize);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader('✅', 'Order Summary'),
        const SizedBox(height: 14),
        // Map placeholder
        Container(
          height: 160,
          decoration: BoxDecoration(
            color: const Color(0xFF1A2A1A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: kBorder),
          ),
          child: Stack(
            children: [
              // Fake map grid
              CustomPaint(
                size: const Size(double.infinity, 160),
                painter: _MapPainter(),
              ),
              // Route line
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        color: kGreen,
                        size: 14,
                      ),
                      const SizedBox(width: 6),
                      Container(width: 60, height: 2, color: kBrand),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.location_on_rounded,
                        color: kRed,
                        size: 14,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        vehicle.eta,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: kBrand,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Live Route',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Summary card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: kBorder),
          ),
          child: Column(
            children: [
              _summaryRow(
                'From',
                _pickupCtrl.text,
                Icons.radio_button_checked_rounded,
                kGreen,
              ),
              const SizedBox(height: 10),
              _summaryRow(
                'To',
                _dropCtrl.text,
                Icons.location_on_rounded,
                kRed,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(color: kBorder, height: 1),
              ),
              _detailRow('Package', '${pkg.icon} ${pkg.label} (${pkg.weight})'),
              const SizedBox(height: 6),
              _detailRow('Vehicle', '${vehicle.icon} ${vehicle.label}'),
              const SizedBox(height: 6),
              _detailRow('Fragile', _fragile ? '⚠️ Yes (+₹20)' : 'No'),
              if (_scheduledPickup) ...[
                const SizedBox(height: 6),
                _detailRow('Scheduled', '🕐 ${_scheduledTime.format(context)}'),
              ],
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(color: kBorder, height: 1),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Amount',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '₹${_estimatedPrice.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: kBrand,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Payment methods
        _sectionHeader('💳', 'Payment Method'),
        const SizedBox(height: 10),
        _buildPaymentOptions(),
      ],
    );
  }

  Widget _buildPaymentOptions() {
    return Row(
      children: [
        Expanded(child: _payBtn('💵', 'Cash', true)),
        const SizedBox(width: 10),
        Expanded(child: _payBtn('📱', 'UPI', false)),
        const SizedBox(width: 10),
        Expanded(child: _payBtn('💳', 'Card', false)),
      ],
    );
  }

  Widget _payBtn(String icon, String label, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: selected ? kBrand.withOpacity(0.15) : kCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? kBrand : kBorder,
          width: selected ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: selected ? kBrand : kMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, IconData icon, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 10, color: kMuted)),
            const SizedBox(height: 2),
            SizedBox(
              width: 260,
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _detailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: kMuted)),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  // ── Action Buttons ──
  Widget _buildActionButtons() {
    return Row(
      children: [
        if (_step > 0)
          Expanded(
            child: OutlinedButton(
              onPressed: () => setState(() => _step--),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: kBorder),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Back',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        if (_step > 0) const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: () {
              if (_step < 3) {
                setState(() => _step++);
              } else {
                _confirmOrder();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kBrand,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
            ),
            child: Text(
              _step < 3 ? 'Continue →' : '🏍️ Confirm Pickup',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
        ),
      ],
    );
  }

  void _confirmOrder() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        backgroundColor: kCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 52)),
              const SizedBox(height: 16),
              const Text(
                'Pickup Booked!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Order #PK${DateTime.now().millisecond.toString().padLeft(6, '0')}\nA rider will arrive in ${vehicleOptions.firstWhere((v) => v.type == _selectedVehicle).eta}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: kMuted,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: kBrand.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kBrand.withOpacity(0.4)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _statChip(
                      'Amount',
                      '₹${_estimatedPrice.toStringAsFixed(0)}',
                    ),
                    Container(width: 1, height: 30, color: kBorder),
                    _statChip(
                      'ETA',
                      vehicleOptions
                          .firstWhere((v) => v.type == _selectedVehicle)
                          .eta,
                    ),
                    Container(width: 1, height: 30, color: kBorder),
                    _statChip('Status', 'Assigned'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    setState(() => _step = 0);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kBrand,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Track Live',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Close', style: TextStyle(color: kMuted)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statChip(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: kBrand,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 10, color: kMuted)),
      ],
    );
  }

  // ── Helpers ──
  Widget _sectionHeader(String icon, String title) {
    return Row(
      children: [
        Text(icon, style: const TextStyle(fontSize: 16)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _inputField(
    String hint,
    TextEditingController ctrl,
    IconData icon, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBorder),
      ),
      child: TextField(
        controller: ctrl,
        keyboardType: keyboard,
        style: const TextStyle(color: Colors.white, fontSize: 13),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: kMuted, size: 18),
          hintText: hint,
          hintStyle: const TextStyle(color: kMuted, fontSize: 12),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          isDense: true,
        ),
      ),
    );
  }
}

// ─── TAB 2: MY ORDERS ─────────────────────────────────────────────────────────

class MyOrdersTab extends StatefulWidget {
  const MyOrdersTab({super.key});
  @override
  State<MyOrdersTab> createState() => _MyOrdersTabState();
}

class _MyOrdersTabState extends State<MyOrdersTab> {
  String _filter = 'All';
  final filters = ['All', 'Active', 'Completed', 'Cancelled'];

  List<PickupOrder> get filtered => sampleOrders.where((o) {
    if (_filter == 'Active') {
      return [
        PickupStatus.scheduled,
        PickupStatus.assigned,
        PickupStatus.enroute,
        PickupStatus.arrived,
      ].contains(o.status);
    }
    if (_filter == 'Completed') return o.status == PickupStatus.completed;
    if (_filter == 'Cancelled') return o.status == PickupStatus.cancelled;
    return true;
  }).toList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Filter chips
        SizedBox(
          height: 52,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            itemCount: filters.length,
            itemBuilder: (ctx, i) {
              final sel = _filter == filters[i];
              return GestureDetector(
                onTap: () => setState(() => _filter = filters[i]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: sel ? kBrand : kCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: sel ? kBrand : kBorder),
                  ),
                  child: Text(
                    filters[i],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: sel ? Colors.black : kMuted,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        // Orders list
        Expanded(
          child: filtered.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('📋', style: TextStyle(fontSize: 48)),
                      SizedBox(height: 12),
                      Text(
                        'No orders found',
                        style: TextStyle(color: kMuted, fontSize: 15),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (ctx, i) => _buildOrderCard(filtered[i]),
                ),
        ),
      ],
    );
  }

  Widget _buildOrderCard(PickupOrder order) {
    final statusInfo = _statusInfo(order.status);
    return GestureDetector(
      onTap: () => _openOrderDetail(order),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: kBorder),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header row
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: kBrand.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          order.vehicle == VehicleType.bike
                              ? '🏍️'
                              : order.vehicle == VehicleType.auto
                              ? '🛺'
                              : order.vehicle == VehicleType.car
                              ? '🚗'
                              : '🚚',
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.id,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '${order.date} · ${order.time}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: kMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: statusInfo['bg'] as Color,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          statusInfo['label'] as String,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: statusInfo['text'] as Color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  // Route
                  _routeDisplay(order.pickupAddress, order.dropAddress),
                  const SizedBox(height: 14),
                  // Bottom row
                  Row(
                    children: [
                      const Icon(
                        Icons.receipt_long_rounded,
                        color: kMuted,
                        size: 14,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '₹${order.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: kBrand,
                        ),
                      ),
                      const Spacer(),
                      if (order.eta != null)
                        Row(
                          children: [
                            const Icon(
                              Icons.access_time_rounded,
                              color: kGreen,
                              size: 13,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              order.eta!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: kGreen,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
            // Rider row if assigned
            if (order.riderName != null)
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: kBorder, width: 0.5)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: kBrand.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text('👨', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.riderName!,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: kBrand,
                                size: 12,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                '${order.riderRating?.toStringAsFixed(1)}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: kMuted,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        _iconBtn(Icons.phone_rounded, kGreen),
                        const SizedBox(width: 8),
                        _iconBtn(Icons.message_rounded, kBlue),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _routeDisplay(String from, String to) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          children: [
            const Icon(Icons.circle, color: kGreen, size: 10),
            Container(
              width: 1.5,
              height: 20,
              color: kBorder,
              margin: const EdgeInsets.symmetric(vertical: 2),
            ),
            const Icon(Icons.location_on_rounded, color: kRed, size: 12),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                from,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: Colors.white70),
              ),
              const SizedBox(height: 10),
              Text(
                to,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: Colors.white70),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _iconBtn(IconData icon, Color color) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Icon(icon, color: color, size: 16),
    );
  }

  Map<String, dynamic> _statusInfo(PickupStatus status) {
    switch (status) {
      case PickupStatus.scheduled:
        return {
          'bg': const Color(0xFF1A2A3A),
          'text': kBlue,
          'label': '🕐 Scheduled',
        };
      case PickupStatus.assigned:
        return {
          'bg': const Color(0xFF2A1A0A),
          'text': kBrand,
          'label': '✅ Assigned',
        };
      case PickupStatus.enroute:
        return {
          'bg': const Color(0xFF2A1A0A),
          'text': kBrand,
          'label': '🏍️ En Route',
        };
      case PickupStatus.arrived:
        return {
          'bg': const Color(0xFF1A2A1A),
          'text': kGreen,
          'label': '📍 Arrived',
        };
      case PickupStatus.completed:
        return {
          'bg': const Color(0xFF1A2A1A),
          'text': kGreen,
          'label': '✅ Delivered',
        };
      case PickupStatus.cancelled:
        return {
          'bg': const Color(0xFF2A1A1A),
          'text': kRed,
          'label': '❌ Cancelled',
        };
    }
  }

  void _openOrderDetail(PickupOrder order) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _OrderDetailSheet(order: order),
    );
  }
}

// ─── ORDER DETAIL SHEET ───────────────────────────────────────────────────────

class _OrderDetailSheet extends StatelessWidget {
  final PickupOrder order;
  const _OrderDetailSheet({required this.order});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      builder: (_, sc) => Container(
        decoration: const BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: kBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text(
                    'Order Details',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: kMuted),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: sc,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Status timeline
                    _buildTimeline(),
                    const SizedBox(height: 20),
                    // Addresses
                    _infoCard([
                      _infoRow(
                        Icons.radio_button_checked_rounded,
                        kGreen,
                        'Pickup',
                        order.pickupAddress,
                      ),
                      const SizedBox(height: 12),
                      _infoRow(
                        Icons.location_on_rounded,
                        kRed,
                        'Drop',
                        order.dropAddress,
                      ),
                    ]),
                    const SizedBox(height: 14),
                    // Contact cards
                    Row(
                      children: [
                        Expanded(
                          child: _contactCard(
                            'Sender',
                            order.pickupName,
                            order.pickupPhone,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _contactCard(
                            'Receiver',
                            order.dropName,
                            order.dropPhone,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // Rider
                    if (order.riderName != null) _riderCard(),
                    // Bill
                    const SizedBox(height: 14),
                    _infoCard([
                      const Text(
                        'Bill Summary',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _billRow(
                        'Base Fare',
                        '₹${(order.price * 0.7).toStringAsFixed(0)}',
                      ),
                      const SizedBox(height: 6),
                      _billRow(
                        'Distance',
                        '₹${(order.price * 0.2).toStringAsFixed(0)}',
                      ),
                      const SizedBox(height: 6),
                      _billRow(
                        'Handling',
                        '₹${(order.price * 0.1).toStringAsFixed(0)}',
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Divider(color: kBorder, height: 1),
                      ),
                      _billRow(
                        'Total',
                        '₹${order.price.toStringAsFixed(0)}',
                        bold: true,
                      ),
                    ]),
                    const SizedBox(height: 20),
                    // Actions
                    if ([
                      PickupStatus.scheduled,
                      PickupStatus.assigned,
                    ].contains(order.status))
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.cancel_outlined,
                            color: kRed,
                            size: 18,
                          ),
                          label: const Text(
                            'Cancel Order',
                            style: TextStyle(
                              color: kRed,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: kRed),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    if (order.status == PickupStatus.completed)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.star_rounded, size: 18),
                          label: const Text(
                            'Rate Rider',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kBrand,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 0,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline() {
    final steps = [
      {'icon': '📋', 'label': 'Order Placed', 'done': true},
      {'icon': '✅', 'label': 'Rider Assigned', 'done': order.riderName != null},
      {
        'icon': '🏍️',
        'label': 'En Route',
        'done':
            order.status == PickupStatus.enroute ||
            order.status == PickupStatus.arrived ||
            order.status == PickupStatus.completed,
      },
      {
        'icon': '📦',
        'label': 'Picked Up',
        'done':
            order.status == PickupStatus.arrived ||
            order.status == PickupStatus.completed,
      },
      {
        'icon': '🎉',
        'label': 'Delivered',
        'done': order.status == PickupStatus.completed,
      },
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder),
      ),
      child: Row(
        children: List.generate(steps.length, (i) {
          final done = steps[i]['done'] as bool;
          return Expanded(
            child: Row(
              children: [
                Column(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: done ? kBrand.withOpacity(0.15) : kCard,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: done ? kBrand : kBorder,
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          steps[i]['icon'] as String,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: 48,
                      child: Text(
                        steps[i]['label'] as String,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 8,
                          color: done ? kBrand : kMuted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                if (i < steps.length - 1)
                  Expanded(
                    child: Container(
                      height: 2,
                      margin: const EdgeInsets.only(bottom: 20),
                      color: done ? kBrand : kBorder,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _riderCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: kBrand.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text('👨', style: TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.riderName!,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: kBrand, size: 14),
                    const SizedBox(width: 3),
                    Text(
                      '${order.riderRating?.toStringAsFixed(1)} · Your Rider',
                      style: const TextStyle(fontSize: 12, color: kMuted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: kGreen.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kGreen.withOpacity(0.3)),
            ),
            child: const Icon(Icons.phone_rounded, color: kGreen, size: 18),
          ),
          const SizedBox(width: 8),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: kBlue.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kBlue.withOpacity(0.3)),
            ),
            child: const Icon(Icons.message_rounded, color: kBlue, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _infoRow(IconData icon, Color color, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 10, color: kMuted)),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _contactCard(String role, String name, String phone) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(role, style: const TextStyle(fontSize: 10, color: kMuted)),
          const SizedBox(height: 4),
          Text(
            name,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(phone, style: const TextStyle(fontSize: 11, color: kMuted)),
        ],
      ),
    );
  }

  Widget _billRow(String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: bold ? Colors.white : kMuted,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            color: bold ? kBrand : Colors.white,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ─── TAB 3: TRACK LIVE ────────────────────────────────────────────────────────

class TrackLiveTab extends StatefulWidget {
  const TrackLiveTab({super.key});
  @override
  State<TrackLiveTab> createState() => _TrackLiveTabState();
}

class _TrackLiveTabState extends State<TrackLiveTab>
    with TickerProviderStateMixin {
  late AnimationController _pulseCtrl;
  late AnimationController _riderCtrl;
  late Animation<double> _pulseAnim;
  late Animation<double> _riderAnim;
  int _progressStep = 2; // enroute

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _riderCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));
    _riderAnim = Tween<double>(
      begin: 0.1,
      end: 0.75,
    ).animate(CurvedAnimation(parent: _riderCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _riderCtrl.dispose();
    super.dispose();
  }

  final activeOrder = sampleOrders[0];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // Map
          _buildLiveMap(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // ETA card
                _buildEtaCard(),
                const SizedBox(height: 14),
                // Progress bar
                _buildProgressCard(),
                const SizedBox(height: 14),
                // Rider card
                _buildRiderCard(),
                const SizedBox(height: 14),
                // Route card
                _buildRouteCard(),
                const SizedBox(height: 14),
                // SOS / Help
                _buildSOSSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveMap() {
    return SizedBox(
      height: 240,
      child: Stack(
        children: [
          CustomPaint(
            size: const Size(double.infinity, 240),
            painter: _LiveMapPainter(),
          ),
          // Animated rider
          AnimatedBuilder(
            animation: _riderAnim,
            builder: (_, __) {
              return Positioned(
                left: MediaQuery.of(context).size.width * _riderAnim.value,
                top: 100 + math.sin(_riderAnim.value * math.pi) * -40,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: kBrand,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: kBrand.withOpacity(0.5),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Text('🏍️', style: TextStyle(fontSize: 18)),
                    ),
                    Container(width: 2, height: 8, color: kBrand),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: kBrand,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          // Pickup pin (green)
          Positioned(left: 30, top: 90, child: _mapPin(kGreen, '📍')),
          // Drop pin (red)
          Positioned(right: 30, top: 90, child: _mapPin(kRed, '🏁')),
          // LIVE badge
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.75),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  AnimatedBuilder(
                    animation: _pulseAnim,
                    builder: (_, __) => Transform.scale(
                      scale: _pulseAnim.value,
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: kGreen,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    'LIVE',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Order ID
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.75),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                activeOrder.id,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mapPin(Color color, String icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Text(icon, style: const TextStyle(fontSize: 12)),
        ),
        Container(width: 2, height: 10, color: color),
      ],
    );
  }

  Widget _buildEtaCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1500), Color(0xFF2A2200)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kBrand.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          AnimatedBuilder(
            animation: _pulseAnim,
            builder: (_, __) => Transform.scale(
              scale: _pulseAnim.value,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: kBrand.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: kBrand, width: 2),
                ),
                child: const Center(
                  child: Text('🏍️', style: TextStyle(fontSize: 24)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Rider is on the way',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontFamily: 'Poppins'),
                    children: [
                      TextSpan(
                        text: '8 ',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: kBrand,
                        ),
                      ),
                      TextSpan(
                        text: 'min away',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: kGreen.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: kGreen.withOpacity(0.4)),
                ),
                child: const Text(
                  'En Route',
                  style: TextStyle(
                    fontSize: 11,
                    color: kGreen,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '2.4 km left',
                style: TextStyle(fontSize: 11, color: kMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard() {
    final steps = [
      {'label': 'Placed', 'icon': '📋'},
      {'label': 'Assigned', 'icon': '✅'},
      {'label': 'En Route', 'icon': '🏍️'},
      {'label': 'Picked Up', 'icon': '📦'},
      {'label': 'Delivered', 'icon': '🎉'},
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Order Progress',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              Text(
                'Step ${_progressStep + 1}/5',
                style: const TextStyle(fontSize: 12, color: kMuted),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: List.generate(steps.length, (i) {
              final done = i <= _progressStep;
              final active = i == _progressStep;
              return Expanded(
                child: Row(
                  children: [
                    Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: active ? 36 : 30,
                          height: active ? 36 : 30,
                          decoration: BoxDecoration(
                            color: done
                                ? (active ? kBrand : kBrand.withOpacity(0.3))
                                : kSurface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: done ? kBrand : kBorder,
                              width: active ? 2 : 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              steps[i]['icon']!,
                              style: TextStyle(fontSize: active ? 16 : 13),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          steps[i]['label']!,
                          style: TextStyle(
                            fontSize: 8,
                            color: done ? kBrand : kMuted,
                            fontWeight: done
                                ? FontWeight.w700
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    if (i < steps.length - 1)
                      Expanded(
                        child: Container(
                          height: 2,
                          margin: const EdgeInsets.only(bottom: 22),
                          decoration: BoxDecoration(
                            color: i < _progressStep ? kBrand : kBorder,
                            borderRadius: BorderRadius.circular(1),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildRiderCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: kBrand.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: kBrand.withOpacity(0.4), width: 2),
                ),
                child: const Center(
                  child: Text('👨', style: TextStyle(fontSize: 26)),
                ),
              ),
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: kGreen,
                    shape: BoxShape.circle,
                    border: Border.all(color: kCard, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activeOrder.riderName ?? '',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: kBrand, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '${activeOrder.riderRating?.toStringAsFixed(1)} Rating',
                      style: const TextStyle(fontSize: 12, color: kMuted),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(
                        color: kMuted,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'KL07 AB 1234',
                      style: TextStyle(fontSize: 12, color: kMuted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              _actionBtn(Icons.phone_rounded, kGreen),
              const SizedBox(width: 8),
              _actionBtn(Icons.message_rounded, kBlue),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRouteCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        children: [
          _routeRow(
            Icons.radio_button_checked_rounded,
            kGreen,
            'Pickup',
            activeOrder.pickupAddress,
            activeOrder.pickupName,
          ),
          Container(
            width: 1.5,
            height: 24,
            color: kBorder,
            margin: const EdgeInsets.only(left: 10),
          ),
          _routeRow(
            Icons.location_on_rounded,
            kRed,
            'Drop',
            activeOrder.dropAddress,
            activeOrder.dropName,
          ),
        ],
      ),
    );
  }

  Widget _routeRow(
    IconData icon,
    Color color,
    String type,
    String address,
    String name,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      type,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                address,
                style: const TextStyle(fontSize: 11, color: kMuted),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSOSSection() {
    return Row(
      children: [
        Expanded(
          child: _sosBtn(
            Icons.sos_rounded,
            'SOS Help',
            'Emergency support',
            kRed,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _sosBtn(
            Icons.support_agent_rounded,
            'Support',
            'Chat with us',
            kBlue,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _sosBtn(
            Icons.share_location_rounded,
            'Share',
            'Share live location',
            kGreen,
          ),
        ),
      ],
    );
  }

  Widget _sosBtn(IconData icon, String label, String sub, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            sub,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 9, color: kMuted),
          ),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Icon(icon, color: color, size: 18),
    );
  }
}

// ─── MAP PAINTERS ─────────────────────────────────────────────────────────────

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFF1A2A1A);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bg);
    final gridPaint = Paint()
      ..color = const Color(0xFF2A3A2A)
      ..strokeWidth = 0.8;
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    final roadPaint = Paint()
      ..color = const Color(0xFF3A4A3A)
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(0, size.height * 0.6),
      Offset(size.width, size.height * 0.6),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.3, 0),
      Offset(size.width * 0.3, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.7, 0),
      Offset(size.width * 0.7, size.height),
      roadPaint,
    );
  }

  @override
  bool shouldRepaint(_) => false;
}

class _LiveMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFF1A1F2E);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bg);
    // Grid
    final gridPaint = Paint()
      ..color = const Color(0xFF252B3A)
      ..strokeWidth = 0.8;
    for (double x = 0; x < size.width; x += 28) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    // Roads
    final mainRoad = Paint()
      ..color = const Color(0xFF353D55)
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    final sideRoad = Paint()
      ..color = const Color(0xFF2D3347)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(0, size.height * 0.55),
      Offset(size.width, size.height * 0.55),
      mainRoad,
    );
    canvas.drawLine(
      Offset(size.width * 0.25, 0),
      Offset(size.width * 0.25, size.height),
      sideRoad,
    );
    canvas.drawLine(
      Offset(size.width * 0.65, 0),
      Offset(size.width * 0.65, size.height),
      sideRoad,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.25),
      Offset(size.width, size.height * 0.25),
      sideRoad,
    );
    // Route path (dashed yellow)
    final routePaint = Paint()
      ..color = kBrand
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(50, size.height * 0.55)
      ..cubicTo(
        size.width * 0.3,
        size.height * 0.55,
        size.width * 0.6,
        size.height * 0.3,
        size.width - 50,
        size.height * 0.55,
      );
    canvas.drawPath(path, routePaint);
  }

  @override
  bool shouldRepaint(_) => false;
}
