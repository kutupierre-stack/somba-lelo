class OrderItem {
  const OrderItem({
    required this.productId,
    required this.name,
    required this.quantity,
    required this.unitPrice,
    this.imageUrl,
  });

  final String productId;
  final String name;
  final int quantity;
  final num unitPrice;
  final String? imageUrl;

  num get lineTotal => unitPrice * quantity;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId']?.toString() ?? json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      quantity: json['quantity'] is int
          ? json['quantity'] as int
          : int.tryParse(json['quantity']?.toString() ?? '1') ?? 1,
      unitPrice: json['unitPrice'] is num
          ? json['unitPrice'] as num
          : json['price'] is num
              ? json['price'] as num
              : num.tryParse(json['price']?.toString() ?? '0') ?? 0,
      imageUrl: json['imageUrl']?.toString(),
    );
  }
}

class Order {
  const Order({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.items,
    required this.total,
    this.currency = 'CDF',
    this.createdAt,
    this.deliveryFee,
  });

  final String id;
  final String orderNumber;
  final String status;
  final List<OrderItem> items;
  final num total;
  final String currency;
  final DateTime? createdAt;
  final num? deliveryFee;

  factory Order.fromJson(Map<String, dynamic> json) {
    final itemsRaw = json['items'];
    return Order(
      id: json['id']?.toString() ?? '',
      orderNumber: json['orderNumber']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Non assigné',
      items: itemsRaw is List
          ? itemsRaw
              .whereType<Map>()
              .map((e) => OrderItem.fromJson(Map<String, dynamic>.from(e)))
              .toList()
          : const [],
      total: json['total'] is num
          ? json['total'] as num
          : num.tryParse(json['total']?.toString() ?? '0') ?? 0,
      currency: json['currency']?.toString() ?? 'CDF',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      deliveryFee: json['deliveryFee'] is num
          ? json['deliveryFee'] as num
          : num.tryParse(json['deliveryFee']?.toString() ?? ''),
    );
  }
}
