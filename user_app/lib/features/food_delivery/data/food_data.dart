import '../models/food_item.dart';

class FoodData {
  static const List<String> categories = [
    'All',
    'Biryani',
    'Pizza',
    'Burgers',
    'Rolls',
    'Desserts',
    'Drinks',
  ];

  static const List<FoodItem> items = [
    // BIRYANI
    FoodItem(
      id: 'b1',
      name: 'Chicken Dum Biryani',
      description:
          'Slow-cooked aromatic basmati rice with tender chicken pieces',
      price: 299,
      imageUrl:
          'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400',
      category: 'Biryani',
      rating: 4.8,
      reviewCount: 2341,
      isVeg: false,
      isBestseller: true,
      prepTime: 35,
      restaurantName: 'The Royal Kitchen',
      restaurantLat: 8.5241,
      restaurantLng: 76.9366,
    ),
    FoodItem(
      id: 'b2',
      name: 'Mutton Biryani',
      description: 'Tender mutton pieces with fragrant saffron rice',
      price: 379,
      imageUrl:
          'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=400',
      category: 'Biryani',
      rating: 4.7,
      reviewCount: 1876,
      isVeg: false,
      prepTime: 45,
      restaurantName: 'The Royal Kitchen',
      restaurantLat: 8.5241,
      restaurantLng: 76.9366,
    ),
    FoodItem(
      id: 'b3',
      name: 'Veg Dum Biryani',
      description: 'Fresh seasonal vegetables cooked with aromatic spices',
      price: 229,
      imageUrl:
          'https://images.unsplash.com/photo-1599043513900-ed6fe01d3833?w=400',
      category: 'Biryani',
      rating: 4.5,
      reviewCount: 987,
      isVeg: true,
      prepTime: 30,
      restaurantName: 'The Royal Kitchen',
      restaurantLat: 8.5241,
      restaurantLng: 76.9366,
    ),

    // PIZZA
    FoodItem(
      id: 'p1',
      name: 'Margherita Pizza',
      description: 'Classic tomato base with mozzarella and fresh basil',
      price: 249,
      imageUrl:
          'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400',
      category: 'Pizza',
      rating: 4.6,
      reviewCount: 1543,
      isVeg: true,
      isBestseller: true,
      prepTime: 25,
      restaurantName: 'Pizza Palace',
      restaurantLat: 8.5300,
      restaurantLng: 76.9400,
    ),
    FoodItem(
      id: 'p2',
      name: 'Pepperoni Pizza',
      description: 'Loaded with spicy pepperoni and extra cheese',
      price: 349,
      imageUrl:
          'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=400',
      category: 'Pizza',
      rating: 4.7,
      reviewCount: 2109,
      isVeg: false,
      prepTime: 25,
      restaurantName: 'Pizza Palace',
      restaurantLat: 8.5300,
      restaurantLng: 76.9400,
    ),
    FoodItem(
      id: 'p3',
      name: 'BBQ Chicken Pizza',
      description: 'Smoky BBQ sauce with grilled chicken and onions',
      price: 379,
      imageUrl:
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400',
      category: 'Pizza',
      rating: 4.5,
      reviewCount: 1234,
      isVeg: false,
      prepTime: 28,
      restaurantName: 'Pizza Palace',
      restaurantLat: 8.5300,
      restaurantLng: 76.9400,
    ),

    // BURGERS
    FoodItem(
      id: 'bu1',
      name: 'Smash Burger',
      description: 'Double smash patty with special sauce and pickles',
      price: 199,
      imageUrl:
          'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
      category: 'Burgers',
      rating: 4.8,
      reviewCount: 3421,
      isVeg: false,
      isBestseller: true,
      prepTime: 15,
      restaurantName: 'Burger King',
      restaurantLat: 8.5400,
      restaurantLng: 76.9500,
    ),
    FoodItem(
      id: 'bu2',
      name: 'Crispy Veg Burger',
      description: 'Crispy veggie patty with coleslaw and chipotle mayo',
      price: 149,
      imageUrl:
          'https://images.unsplash.com/photo-1550317138-10000687a72b?w=400',
      category: 'Burgers',
      rating: 4.4,
      reviewCount: 876,
      isVeg: true,
      prepTime: 12,
      restaurantName: 'Burger King',
      restaurantLat: 8.5400,
      restaurantLng: 76.9500,
    ),

    // ROLLS
    FoodItem(
      id: 'r1',
      name: 'Chicken Kathi Roll',
      description: 'Spicy chicken tikka wrapped in flaky paratha',
      price: 129,
      imageUrl:
          'https://images.unsplash.com/photo-1626700051175-6818013e1d4f?w=400',
      category: 'Rolls',
      rating: 4.6,
      reviewCount: 1654,
      isVeg: false,
      isBestseller: true,
      prepTime: 15,
      restaurantName: 'Roll Junction',
      restaurantLat: 8.5500,
      restaurantLng: 76.9600,
    ),
    FoodItem(
      id: 'r2',
      name: 'Paneer Roll',
      description: 'Grilled paneer tikka with mint chutney in soft wrap',
      price: 119,
      imageUrl:
          'https://media.istockphoto.com/id/1352474720/photo/fresh-paneer-roll-with-fresh-tomatos-salad-cheese-and-onions-isolated-on-bright-blue.webp?a=1&b=1&s=612x612&w=0&k=20&c=HHeBNencFEcT2ZplHH2SJ-5us8L-m8GYHmfMhoMuzaw=',
      category: 'Rolls',
      rating: 4.4,
      reviewCount: 987,
      isVeg: true,
      prepTime: 12,
      restaurantName: 'Roll Junction',
      restaurantLat: 8.5500,
      restaurantLng: 76.9600,
    ),

    // DESSERTS
    FoodItem(
      id: 'd1',
      name: 'Gulab Jamun',
      description: 'Soft milk dumplings soaked in rose sugar syrup (4 pcs)',
      price: 89,
      imageUrl:
          'https://media.istockphoto.com/id/521802535/photo/gulab-jamun-12.webp?a=1&b=1&s=612x612&w=0&k=20&c=Mri9HwChsS3eLZYXOMVHGL49Y3gLNhD-Ez-QIYeEfwQ=',
      category: 'Desserts',
      rating: 4.9,
      reviewCount: 2876,
      isVeg: true,
      isBestseller: true,
      prepTime: 5,
      restaurantName: 'Sweet Tooth',
      restaurantLat: 8.5600,
      restaurantLng: 76.9700,
    ),
    FoodItem(
      id: 'd2',
      name: 'Chocolate Brownie',
      description: 'Warm fudgy brownie with vanilla ice cream',
      price: 149,
      imageUrl:
          'https://images.unsplash.com/photo-1564355808539-22fda35bed7e?w=400',
      category: 'Desserts',
      rating: 4.7,
      reviewCount: 1432,
      isVeg: true,
      prepTime: 8,
      restaurantName: 'Sweet Tooth',
      restaurantLat: 8.5600,
      restaurantLng: 76.9700,
    ),

    // DRINKS
    FoodItem(
      id: 'dr1',
      name: 'Mango Lassi',
      description: 'Fresh mango blended with creamy yogurt',
      price: 79,
      imageUrl:
          'https://images.unsplash.com/photo-1553361371-9b22f78e8b1d?w=400',
      category: 'Drinks',
      rating: 4.8,
      reviewCount: 2109,
      isVeg: true,
      isBestseller: true,
      prepTime: 5,
      restaurantName: 'Lassi Shop',
      restaurantLat: 8.5700,
      restaurantLng: 76.9800,
    ),
    FoodItem(
      id: 'dr2',
      name: 'Cold Coffee',
      description: 'Rich espresso blended with milk and ice cream',
      price: 99,
      imageUrl:
          'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=400',
      category: 'Drinks',
      rating: 4.6,
      reviewCount: 1654,
      isVeg: true,
      prepTime: 5,
      restaurantName: 'Lassi Shop',
      restaurantLat: 8.5700,
      restaurantLng: 76.9800,
    ),
  ];

  static List<FoodItem> getByCategory(String category) {
    if (category == 'All') return items;
    return items.where((f) => f.category == category).toList();
  }
}
