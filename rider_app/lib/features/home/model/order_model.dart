class OrderModel {
  final String id;
  final String pickupAddress;
  final String deliveryAddress;
  final double total;
  final String status;

  OrderModel({
    required this.id,
    required this.pickupAddress,
    required this.deliveryAddress,
    required this.total,
    required this.status,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'],
      pickupAddress: map['pickup_address'],
      deliveryAddress: map['delivery_address'],
      total: (map['total'] as num).toDouble(),
      status: map['status'],
    );
  }
}
