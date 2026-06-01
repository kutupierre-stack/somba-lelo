class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    this.description,
    this.imageUrl,
    this.images = const [],
    this.categoryId,
    this.categoryName,
    this.sellerId,
    this.shopName,
    this.stock = 0,
    this.status = 'Actif',
    this.brand,
    this.likes = 0,
  });

  final String id;
  final String name;
  final num price;
  final String currency;
  final String? description;
  final String? imageUrl;
  final List<String> images;
  final String? categoryId;
  final String? categoryName;
  final String? sellerId;
  final String? shopName;
  final int stock;
  final String status;
  final String? brand;
  final int likes;

  bool get isAvailable => status == 'Actif' && stock > 0;

  /// Nom de catégorie affiché (champ `category` côté API / Firestore React).
  String get displayCategory =>
      categoryName ?? categoryId ?? 'Autres';

  factory Product.fromJson(Map<String, dynamic> json) {
    final imagesRaw = json['images'];
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      price: json['price'] is num
          ? json['price'] as num
          : num.tryParse(json['price']?.toString() ?? '0') ?? 0,
      currency: json['currency']?.toString() ?? 'CDF',
      description: json['description']?.toString(),
      imageUrl: json['imageUrl']?.toString() ??
          json['image']?.toString() ??
          (imagesRaw is List && imagesRaw.isNotEmpty
              ? imagesRaw.first.toString()
              : null),
      images: imagesRaw is List
          ? imagesRaw.map((e) => e.toString()).toList()
          : const [],
      categoryId: json['categoryId']?.toString(),
      categoryName: json['categoryName']?.toString() ??
          json['category']?.toString(),
      sellerId: json['sellerId']?.toString(),
      shopName: json['shopName']?.toString(),
      stock: json['stock'] is int
          ? json['stock'] as int
          : int.tryParse(json['stock']?.toString() ?? '0') ?? 0,
      status: json['status']?.toString() ?? 'Actif',
      brand: json['brand']?.toString(),
      likes: json['likes'] is int
          ? json['likes'] as int
          : int.tryParse(json['likes']?.toString() ?? '0') ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'currency': currency,
        'description': description,
        'imageUrl': imageUrl,
        'images': images,
        'categoryId': categoryId,
        'categoryName': categoryName,
        'sellerId': sellerId,
        'shopName': shopName,
        'stock': stock,
        'status': status,
        'brand': brand,
        'likes': likes,
      };
}
