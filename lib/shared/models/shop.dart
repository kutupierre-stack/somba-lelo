class Shop {
  const Shop({
    required this.id,
    required this.name,
    this.description,
    this.logoUrl,
    this.sellerId,
    this.productCount = 0,
  });

  final String id;
  final String name;
  final String? description;
  final String? logoUrl;
  final String? sellerId;
  final int productCount;

  factory Shop.fromJson(Map<String, dynamic> json) {
    return Shop(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? json['shopName']?.toString() ?? '',
      description: json['description']?.toString(),
      logoUrl: json['logoUrl']?.toString(),
      sellerId: json['sellerId']?.toString(),
      productCount: json['productCount'] is int
          ? json['productCount'] as int
          : int.tryParse(json['productCount']?.toString() ?? '0') ?? 0,
    );
  }
}
