import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SwiftGo Grocery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF5F5F0),
        fontFamily: 'Poppins',
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF0C831F),
          surface: Colors.white,
        ),
      ),
      home: const GroceryPage(),
    );
  }
}

// ─── MODELS ──────────────────────────────────────────────────────────────────

class Product {
  final int id;
  final String name;
  final String image;
  final double price;
  final double? originalPrice;
  final String weight;
  final String category;
  final bool isBestSeller;
  final bool isOrganic;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.originalPrice,
    required this.weight,
    required this.category,
    this.isBestSeller = false,
    this.isOrganic = false,
    this.quantity = 0,
  });

  int get discountPercent {
    if (originalPrice == null || originalPrice == 0) return 0;
    return (((originalPrice! - price) / originalPrice!) * 100).round();
  }
}

class Category {
  final String id;
  final String name;
  final String icon;
  final Color color;
  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

// ─── DATA ────────────────────────────────────────────────────────────────────

final List<Category> categories = const [
  Category(id: 'all', name: 'All', icon: '🛒', color: Color(0xFF0C831F)),
  Category(id: 'fruits', name: 'Fruits', icon: '🍎', color: Color(0xFFFF5722)),
  Category(
    id: 'vegetables',
    name: 'Veggies',
    icon: '🥦',
    color: Color(0xFF4CAF50),
  ),
  Category(id: 'dairy', name: 'Dairy', icon: '🥛', color: Color(0xFF2196F3)),
  Category(id: 'bakery', name: 'Bakery', icon: '🍞', color: Color(0xFFFF9800)),
  Category(id: 'snacks', name: 'Snacks', icon: '🍪', color: Color(0xFF9C27B0)),
  Category(
    id: 'beverages',
    name: 'Drinks',
    icon: '🧃',
    color: Color(0xFF00BCD4),
  ),
  Category(id: 'grains', name: 'Grains', icon: '🌾', color: Color(0xFF795548)),
  Category(
    id: 'personal',
    name: 'Personal',
    icon: '🧴',
    color: Color(0xFFE91E63),
  ),
  Category(
    id: 'cleaning',
    name: 'Cleaning',
    icon: '🧹',
    color: Color(0xFF607D8B),
  ),
];

List<Product> buildProducts() => [
  // FRUITS
  Product(
    id: 1,
    name: 'Fresh Bananas',
    image: '🍌',
    price: 35,
    originalPrice: 45,
    weight: '500g',
    category: 'fruits',
    isBestSeller: true,
  ),
  Product(
    id: 2,
    name: 'Red Apple',
    image: '🍎',
    price: 120,
    originalPrice: 150,
    weight: '4 pcs',
    category: 'fruits',
  ),
  Product(
    id: 3,
    name: 'Sweet Mango',
    image: '🥭',
    price: 89,
    originalPrice: 110,
    weight: '1 kg',
    category: 'fruits',
    isBestSeller: true,
  ),
  Product(
    id: 4,
    name: 'Watermelon',
    image: '🍉',
    price: 55,
    weight: '1 piece',
    category: 'fruits',
  ),
  Product(
    id: 5,
    name: 'Grapes',
    image: '🍇',
    price: 79,
    originalPrice: 99,
    weight: '500g',
    category: 'fruits',
  ),
  Product(
    id: 6,
    name: 'Orange',
    image: '🍊',
    price: 60,
    weight: '4 pcs',
    category: 'fruits',
  ),
  Product(
    id: 7,
    name: 'Strawberry',
    image: '🍓',
    price: 149,
    originalPrice: 180,
    weight: '250g',
    category: 'fruits',
  ),
  Product(
    id: 8,
    name: 'Kiwi',
    image: '🥝',
    price: 99,
    weight: '3 pcs',
    category: 'fruits',
  ),
  // VEGETABLES
  Product(
    id: 9,
    name: 'Tomato',
    image: '🍅',
    price: 29,
    originalPrice: 40,
    weight: '500g',
    category: 'vegetables',
    isBestSeller: true,
  ),
  Product(
    id: 10,
    name: 'Onion',
    image: '🧅',
    price: 25,
    weight: '500g',
    category: 'vegetables',
  ),
  Product(
    id: 11,
    name: 'Potato',
    image: '🥔',
    price: 22,
    weight: '1 kg',
    category: 'vegetables',
    isBestSeller: true,
  ),
  Product(
    id: 12,
    name: 'Carrot',
    image: '🥕',
    price: 35,
    originalPrice: 45,
    weight: '500g',
    category: 'vegetables',
    isOrganic: true,
  ),
  Product(
    id: 13,
    name: 'Broccoli',
    image: '🥦',
    price: 69,
    weight: '1 piece',
    category: 'vegetables',
    isOrganic: true,
  ),
  Product(
    id: 14,
    name: 'Cucumber',
    image: '🥒',
    price: 19,
    weight: '2 pcs',
    category: 'vegetables',
  ),
  Product(
    id: 15,
    name: 'Capsicum',
    image: '🫑',
    price: 45,
    originalPrice: 60,
    weight: '250g',
    category: 'vegetables',
  ),
  Product(
    id: 16,
    name: 'Spinach',
    image: '🥬',
    price: 29,
    weight: '200g',
    category: 'vegetables',
    isOrganic: true,
  ),
  Product(
    id: 17,
    name: 'Garlic',
    image: '🧄',
    price: 39,
    weight: '100g',
    category: 'vegetables',
  ),
  Product(
    id: 18,
    name: 'Corn',
    image: '🌽',
    price: 15,
    weight: '1 piece',
    category: 'vegetables',
  ),
  // DAIRY
  Product(
    id: 19,
    name: 'Full Cream Milk',
    image: '🥛',
    price: 62,
    weight: '1 litre',
    category: 'dairy',
    isBestSeller: true,
  ),
  Product(
    id: 20,
    name: 'Cheddar Cheese',
    image: '🧀',
    price: 179,
    originalPrice: 220,
    weight: '200g',
    category: 'dairy',
  ),
  Product(
    id: 21,
    name: 'Butter',
    image: '🧈',
    price: 52,
    weight: '100g',
    category: 'dairy',
    isBestSeller: true,
  ),
  Product(
    id: 22,
    name: 'Curd (Dahi)',
    image: '🍦',
    price: 45,
    weight: '400g',
    category: 'dairy',
  ),
  Product(
    id: 23,
    name: 'Paneer',
    image: '🟨',
    price: 89,
    originalPrice: 110,
    weight: '200g',
    category: 'dairy',
  ),
  Product(
    id: 24,
    name: 'Eggs',
    image: '🥚',
    price: 84,
    weight: '12 pcs',
    category: 'dairy',
    isBestSeller: true,
  ),
  // BAKERY
  Product(
    id: 25,
    name: 'White Bread',
    image: '🍞',
    price: 42,
    weight: '400g',
    category: 'bakery',
    isBestSeller: true,
  ),
  Product(
    id: 26,
    name: 'Croissant',
    image: '🥐',
    price: 35,
    weight: '2 pcs',
    category: 'bakery',
  ),
  Product(
    id: 27,
    name: 'Whole Wheat Bread',
    image: '🍞',
    price: 52,
    originalPrice: 62,
    weight: '400g',
    category: 'bakery',
  ),
  Product(
    id: 28,
    name: 'Pav Buns',
    image: '🫓',
    price: 28,
    weight: '6 pcs',
    category: 'bakery',
  ),
  // SNACKS
  Product(
    id: 29,
    name: 'Lays Classic',
    image: '🥔',
    price: 20,
    originalPrice: 25,
    weight: '47g',
    category: 'snacks',
    isBestSeller: true,
  ),
  Product(
    id: 30,
    name: 'Biscuits',
    image: '🍪',
    price: 30,
    weight: '200g',
    category: 'snacks',
  ),
  Product(
    id: 31,
    name: 'Peanut Butter',
    image: '🥜',
    price: 199,
    originalPrice: 249,
    weight: '350g',
    category: 'snacks',
  ),
  Product(
    id: 32,
    name: 'Dark Chocolate',
    image: '🍫',
    price: 99,
    originalPrice: 120,
    weight: '80g',
    category: 'snacks',
  ),
  Product(
    id: 33,
    name: 'Popcorn',
    image: '🍿',
    price: 69,
    weight: '100g',
    category: 'snacks',
  ),
  // BEVERAGES
  Product(
    id: 34,
    name: 'Orange Juice',
    image: '🧃',
    price: 89,
    originalPrice: 110,
    weight: '1 litre',
    category: 'beverages',
  ),
  Product(
    id: 35,
    name: 'Green Tea',
    image: '🍵',
    price: 149,
    weight: '25 bags',
    category: 'beverages',
    isOrganic: true,
  ),
  Product(
    id: 36,
    name: 'Cola 2L',
    image: '🥤',
    price: 99,
    originalPrice: 115,
    weight: '2 litre',
    category: 'beverages',
    isBestSeller: true,
  ),
  Product(
    id: 37,
    name: 'Coconut Water',
    image: '🥥',
    price: 55,
    weight: '200ml',
    category: 'beverages',
  ),
  Product(
    id: 38,
    name: 'Energy Drink',
    image: '⚡',
    price: 120,
    weight: '250ml',
    category: 'beverages',
  ),
  // GRAINS
  Product(
    id: 39,
    name: 'Basmati Rice',
    image: '🌾',
    price: 120,
    originalPrice: 149,
    weight: '1 kg',
    category: 'grains',
    isBestSeller: true,
  ),
  Product(
    id: 40,
    name: 'Whole Wheat Atta',
    image: '🫘',
    price: 65,
    weight: '1 kg',
    category: 'grains',
  ),
  Product(
    id: 41,
    name: 'Toor Dal',
    image: '🫘',
    price: 99,
    originalPrice: 120,
    weight: '500g',
    category: 'grains',
  ),
  Product(
    id: 42,
    name: 'Oats',
    image: '🌾',
    price: 89,
    weight: '500g',
    category: 'grains',
    isOrganic: true,
  ),
  Product(
    id: 43,
    name: 'Semolina (Rava)',
    image: '🌾',
    price: 45,
    weight: '500g',
    category: 'grains',
  ),
  // PERSONAL
  Product(
    id: 44,
    name: 'Shampoo',
    image: '🧴',
    price: 199,
    originalPrice: 249,
    weight: '200ml',
    category: 'personal',
  ),
  Product(
    id: 45,
    name: 'Face Wash',
    image: '🧴',
    price: 149,
    weight: '100ml',
    category: 'personal',
  ),
  Product(
    id: 46,
    name: 'Toothpaste',
    image: '🦷',
    price: 79,
    originalPrice: 99,
    weight: '150g',
    category: 'personal',
    isBestSeller: true,
  ),
  Product(
    id: 47,
    name: 'Hand Wash',
    image: '🧼',
    price: 99,
    weight: '250ml',
    category: 'personal',
  ),
  // CLEANING
  Product(
    id: 48,
    name: 'Dish Soap',
    image: '🧽',
    price: 45,
    weight: '500ml',
    category: 'cleaning',
    isBestSeller: true,
  ),
  Product(
    id: 49,
    name: 'Floor Cleaner',
    image: '🧹',
    price: 89,
    originalPrice: 110,
    weight: '1 litre',
    category: 'cleaning',
  ),
  Product(
    id: 50,
    name: 'Toilet Cleaner',
    image: '🚽',
    price: 65,
    weight: '500ml',
    category: 'cleaning',
  ),
];

// ─── CART CONTROLLER (simple InheritedWidget-style with ChangeNotifier) ──────

class CartNotifier extends ChangeNotifier {
  final Map<int, int> _items = {};

  Map<int, int> get items => _items;

  int quantityOf(int id) => _items[id] ?? 0;

  void add(int id) {
    _items[id] = (_items[id] ?? 0) + 1;
    notifyListeners();
  }

  void remove(int id) {
    if ((_items[id] ?? 0) > 0) {
      _items[id] = _items[id]! - 1;
      if (_items[id] == 0) _items.remove(id);
    }
    notifyListeners();
  }

  int get totalItems => _items.values.fold(0, (a, b) => a + b);

  double totalPrice(List<Product> products) {
    double total = 0;
    for (final p in products) {
      total += p.price * (_items[p.id] ?? 0);
    }
    return total;
  }

  List<Product> cartProducts(List<Product> allProducts) {
    return allProducts.where((p) => (_items[p.id] ?? 0) > 0).toList();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

// ─── GROCERY PAGE ─────────────────────────────────────────────────────────────

class GroceryPage extends StatefulWidget {
  const GroceryPage({super.key});
  @override
  State<GroceryPage> createState() => _GroceryPageState();
}

class _GroceryPageState extends State<GroceryPage>
    with TickerProviderStateMixin {
  static const Color _green = Color(0xFF0C831F);
  static const Color _lightGreen = Color(0xFFE8F5E9);
  static const Color _yellow = Color(0xFFFFC107);
  static const Color _surface = Colors.white;
  static const Color _bg = Color(0xFFF5F5F0);

  final CartNotifier _cart = CartNotifier();
  late final List<Product> _allProducts;
  List<Product> _filtered = [];
  String _selectedCategory = 'all';
  String _searchQuery = '';
  bool _searchActive = false;
  final TextEditingController _searchCtrl = TextEditingController();
  final ScrollController _scrollCtrl = ScrollController();

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _allProducts = buildProducts();
    _filtered = List.from(_allProducts);
    _tabController = TabController(length: categories.length, vsync: this);
    _cart.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _cart.dispose();
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _filterProducts() {
    setState(() {
      _filtered = _allProducts.where((p) {
        final matchCat =
            _selectedCategory == 'all' || p.category == _selectedCategory;
        final matchSearch =
            _searchQuery.isEmpty ||
            p.name.toLowerCase().contains(_searchQuery.toLowerCase());
        return matchCat && matchSearch;
      }).toList();
    });
  }

  void _selectCategory(String id, int index) {
    setState(() {
      _selectedCategory = id;
      _tabController.animateTo(index);
    });
    _filterProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          _buildSliverAppBar(innerBoxIsScrolled),
        ],
        body: Column(
          children: [
            _buildCategoryTabs(),
            Expanded(child: _buildProductGrid()),
          ],
        ),
      ),
      bottomNavigationBar: _cart.totalItems > 0 ? _buildCartBar() : null,
    );
  }

  // ─── SLIVER APP BAR ─────────────────────────────────────────────────────────

  SliverAppBar _buildSliverAppBar(bool innerBoxIsScrolled) {
    return SliverAppBar(
      backgroundColor: _green,
      foregroundColor: Colors.white,
      pinned: true,
      floating: true,
      elevation: 0,
      expandedHeight: _searchActive ? 120 : 160,

      title: _searchActive
          ? TextField(
              controller: _searchCtrl,
              autofocus: true,
              style: const TextStyle(color: Colors.white, fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Search groceries...',
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                border: InputBorder.none,
              ),
              onChanged: (v) {
                _searchQuery = v;
                _filterProducts();
              },
            )
          : const Text(
              'QuickMile Grocery',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
      flexibleSpace: _searchActive
          ? null
          : FlexibleSpaceBar(background: _buildAppBarContent()),
      leading: _searchActive
          ? IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () {
                setState(() {
                  _searchActive = false;
                  _searchQuery = '';
                  _searchCtrl.clear();
                });
                _filterProducts();
              },
            )
          : null,
      actions: [
        if (!_searchActive) ...[
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () => setState(() => _searchActive = true),
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () => _openCart(),
              ),
              if (_cart.totalItems > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: _yellow,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${_cart.totalItems}',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ] else
          IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: () {
              setState(() {
                _searchActive = false;
                _searchQuery = '';
                _searchCtrl.clear();
              });
              _filterProducts();
            },
          ),
      ],
    );
  }

  Widget _buildAppBarContent() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0C831F), Color(0xFF1AAD2C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Kollam, Kerala',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.white,
                    size: 18,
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
                    child: const Row(
                      children: [
                        Icon(Icons.bolt_rounded, color: _yellow, size: 14),
                        SizedBox(width: 3),
                        Text(
                          '10 mins delivery',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => setState(() => _searchActive = true),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.search_rounded,
                        color: Color(0xFF888888),
                        size: 18,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Search "tomato", "milk", "bread"...',
                        style: TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── CATEGORY TABS ──────────────────────────────────────────────────────────

  Widget _buildCategoryTabs() {
    return Container(
      color: _surface,
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemCount: categories.length,
        itemBuilder: (ctx, i) {
          final cat = categories[i];
          final isSelected = _selectedCategory == cat.id;
          return GestureDetector(
            onTap: () => _selectCategory(cat.id, i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? cat.color : const Color(0xFFF5F5F0),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isSelected ? cat.color : const Color(0xFFE0E0E0),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(cat.icon, style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 5),
                  Text(
                    cat.name,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ─── PRODUCT GRID ────────────────────────────────────────────────────────────

  Widget _buildProductGrid() {
    if (_filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('😕', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 12),
            Text(
              'No products found',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 6),
            TextButton(
              onPressed: () {
                setState(() {
                  _selectedCategory = 'all';
                  _searchQuery = '';
                  _searchCtrl.clear();
                  _filtered = List.from(_allProducts);
                });
              },
              child: const Text('Clear filters'),
            ),
          ],
        ),
      );
    }

    // Group products by category when 'all' is selected
    if (_selectedCategory == 'all' && _searchQuery.isEmpty) {
      return _buildGroupedView();
    }

    return GridView.builder(
      controller: _scrollCtrl,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: _filtered.length,
      itemBuilder: (ctx, i) => _buildProductCard(_filtered[i]),
    );
  }

  Widget _buildGroupedView() {
    final grouped = <String, List<Product>>{};
    for (final cat in categories.where((c) => c.id != 'all')) {
      final prods = _allProducts.where((p) => p.category == cat.id).toList();
      if (prods.isNotEmpty) grouped[cat.id] = prods;
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(0, 8, 0, 20),
      itemCount: grouped.length,
      itemBuilder: (ctx, i) {
        final catId = grouped.keys.elementAt(i);
        final prods = grouped[catId]!;
        final cat = categories.firstWhere((c) => c.id == catId);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─ Section header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(cat.icon, style: const TextStyle(fontSize: 18)),
                      const SizedBox(width: 8),
                      Text(
                        cat.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => _selectCategory(
                      catId,
                      categories.indexWhere((c) => c.id == catId),
                    ),
                    child: Text(
                      'See all →',
                      style: TextStyle(
                        fontSize: 12,
                        color: cat.color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // ─ Horizontal scroll
            SizedBox(
              height: 230,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: prods.length,
                itemBuilder: (ctx, j) => SizedBox(
                  width: 160,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: _buildProductCard(prods[j]),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ─── PRODUCT CARD ────────────────────────────────────────────────────────────

  Widget _buildProductCard(Product product) {
    final qty = _cart.quantityOf(product.id);

    return Container(
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image area
          Stack(
            children: [
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9F9F9),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                child: Center(
                  child: Text(
                    product.image,
                    style: const TextStyle(fontSize: 48),
                  ),
                ),
              ),
              // Discount badge
              if (product.discountPercent > 0)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0C831F),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${product.discountPercent}% OFF',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              // Best Seller badge
              if (product.isBestSeller)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3CD),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFFFD700)),
                    ),
                    child: const Text(
                      '⭐ Best',
                      style: TextStyle(
                        color: Color(0xFF856404),
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              // Organic badge
              if (product.isOrganic)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFF0C831F)),
                    ),
                    child: const Text(
                      '🌿 Organic',
                      style: TextStyle(
                        color: Color(0xFF0C831F),
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          // Info
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  product.weight,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF888888),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '₹${product.price.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        if (product.originalPrice != null)
                          Text(
                            '₹${product.originalPrice!.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF888888),
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                      ],
                    ),
                    // Add / counter button
                    qty == 0
                        ? GestureDetector(
                            onTap: () => _cart.add(product.id),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: _lightGreen,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: _green),
                              ),
                              child: const Text(
                                'ADD',
                                style: TextStyle(
                                  color: _green,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              color: _green,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                GestureDetector(
                                  onTap: () => _cart.remove(product.id),
                                  child: const SizedBox(
                                    width: 28,
                                    height: 28,
                                    child: Icon(
                                      Icons.remove_rounded,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ),
                                ),
                                Text(
                                  '$qty',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => _cart.add(product.id),
                                  child: const SizedBox(
                                    width: 28,
                                    height: 28,
                                    child: Icon(
                                      Icons.add_rounded,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── CART BAR ────────────────────────────────────────────────────────────────

  Widget _buildCartBar() {
    final total = _cart.totalPrice(_allProducts);
    return GestureDetector(
      onTap: _openCart,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: _green,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: _green.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${_cart.totalItems}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'View Cart',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Text(
              '₹${total.toStringAsFixed(0)}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.white,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }

  // ─── CART BOTTOM SHEET ───────────────────────────────────────────────────────

  void _openCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _CartSheet(
        cart: _cart,
        allProducts: _allProducts,
        onClose: () => Navigator.pop(ctx),
      ),
    );
  }
}

// ─── CART SHEET ───────────────────────────────────────────────────────────────

class _CartSheet extends StatefulWidget {
  final CartNotifier cart;
  final List<Product> allProducts;
  final VoidCallback onClose;

  const _CartSheet({
    required this.cart,
    required this.allProducts,
    required this.onClose,
  });

  @override
  State<_CartSheet> createState() => _CartSheetState();
}

class _CartSheetState extends State<_CartSheet> {
  static const Color _green = Color(0xFF0C831F);

  @override
  void initState() {
    super.initState();
    widget.cart.addListener(_rebuild);
  }

  void _rebuild() => setState(() {});

  @override
  void dispose() {
    widget.cart.removeListener(_rebuild);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartProds = widget.cart.cartProducts(widget.allProducts);
    final total = widget.cart.totalPrice(widget.allProducts);
    final deliveryFee = total > 200 ? 0.0 : 30.0;
    final grandTotal = total + deliveryFee;

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      minChildSize: 0.4,
      builder: (_, scrollController) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 16, 12),
              child: Row(
                children: [
                  const Text(
                    '🛒 Your Cart',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const Spacer(),
                  if (cartProds.isNotEmpty)
                    TextButton(
                      onPressed: () {
                        widget.cart.clear();
                      },
                      child: const Text(
                        'Clear all',
                        style: TextStyle(color: Colors.red, fontSize: 13),
                      ),
                    ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: widget.onClose,
                  ),
                ],
              ),
            ),
            // Delivery time strip
            Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.bolt_rounded, color: Color(0xFF0C831F), size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Delivery in 10 minutes!',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0C831F),
                    ),
                  ),
                ],
              ),
            ),
            // Cart items
            Expanded(
              child: cartProds.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('🛒', style: TextStyle(fontSize: 48)),
                          SizedBox(height: 12),
                          Text(
                            'Your cart is empty',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: cartProds.length,
                      itemBuilder: (ctx, i) => _buildCartItem(cartProds[i]),
                    ),
            ),
            // Bill summary
            if (cartProds.isNotEmpty) ...[
              Container(
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9F9F9),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFEEEEEE)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bill Details',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _billRow('Items total', '₹${total.toStringAsFixed(0)}'),
                    const SizedBox(height: 6),
                    _billRow(
                      'Delivery fee',
                      deliveryFee == 0
                          ? 'FREE'
                          : '₹${deliveryFee.toStringAsFixed(0)}',
                      valueColor: deliveryFee == 0 ? _green : Colors.black87,
                    ),
                    if (total < 200)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          '  Add ₹${(200 - total).toStringAsFixed(0)} more for free delivery',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF888888),
                          ),
                        ),
                      ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Divider(height: 1),
                    ),
                    _billRow(
                      'Grand Total',
                      '₹${grandTotal.toStringAsFixed(0)}',
                      isBold: true,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _placeOrder(context, grandTotal),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Place Order · ₹${grandTotal.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCartItem(Product product) {
    final qty = widget.cart.quantityOf(product.id);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F0),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(product.image, style: const TextStyle(fontSize: 26)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  product.weight,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF888888),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${(product.price * qty).toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                decoration: BoxDecoration(
                  color: _green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () => widget.cart.remove(product.id),
                      child: const SizedBox(
                        width: 28,
                        height: 28,
                        child: Icon(
                          Icons.remove_rounded,
                          color: Colors.white,
                          size: 14,
                        ),
                      ),
                    ),
                    Text(
                      '$qty',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => widget.cart.add(product.id),
                      child: const SizedBox(
                        width: 28,
                        height: 28,
                        child: Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 14,
                        ),
                      ),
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

  Widget _billRow(
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: Colors.black87,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }

  void _placeOrder(BuildContext context, double total) {
    Navigator.pop(context);
    widget.cart.clear();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('✅', style: TextStyle(fontSize: 52)),
              const SizedBox(height: 16),
              const Text(
                'Order Placed!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your groceries will arrive in 10 minutes\nTotal: ₹${total.toStringAsFixed(0)}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: Color(0xFF666666)),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0C831F),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  minimumSize: const Size(double.infinity, 48),
                  elevation: 0,
                ),
                child: const Text(
                  'Track Order',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
