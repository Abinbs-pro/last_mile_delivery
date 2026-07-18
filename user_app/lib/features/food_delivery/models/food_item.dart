class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;
  final bool isVeg;
  final bool isBestseller;
  final int prepTime; // minutes
  final String restaurantName;
  final double restaurantLat;
  final double restaurantLng;

  const FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.isVeg,
    this.isBestseller = false,
    required this.prepTime,
    required this.restaurantName,
    required this.restaurantLat,
    required this.restaurantLng,
  });
}

class CartItem {
  final FoodItem food;
  int quantity;

  CartItem({required this.food, this.quantity = 1});

  double get totalPrice => food.price * quantity;
}
