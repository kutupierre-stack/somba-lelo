import '../../shared/models/product.dart';
import '../../shared/models/shop.dart';
import '../../shared/models/user_profile.dart';

abstract final class MockData {
  static const demoUser = UserProfile(
    id: 'demo-buyer-1',
    email: 'acheteur@sombalelo.demo',
    displayName: 'Acheteur Demo',
    role: 'buyer',
  );

  static const demoShop = Shop(
    id: 'shop-1',
    name: 'Boutique Kinshasa',
    description: 'Vêtements et accessoires locaux',
    sellerId: 'seller-1',
    productCount: 3,
  );

  static final products = <Product>[
    const Product(
      id: 'p1',
      name: 'Chemise wax premium',
      price: 45000,
      currency: 'CDF',
      description: 'Chemise en tissu wax, coupe moderne.',
      imageUrl: 'https://picsum.photos/seed/somba1/400/400',
      categoryId: 'cat-mode',
      categoryName: 'Mode',
      sellerId: 'seller-1',
      shopName: 'Boutique Kinshasa',
      stock: 12,
      brand: 'Somba Style',
    ),
    const Product(
      id: 'p2',
      name: 'Sac à main cuir',
      price: 89000,
      currency: 'CDF',
      description: 'Sac artisanal en cuir véritable.',
      imageUrl: 'https://picsum.photos/seed/somba2/400/400',
      categoryId: 'cat-accessoires',
      categoryName: 'Accessoires',
      sellerId: 'seller-1',
      shopName: 'Boutique Kinshasa',
      stock: 5,
    ),
    const Product(
      id: 'p3',
      name: 'Sneakers urbaines',
      price: 120000,
      currency: 'CDF',
      description: 'Chaussures confortables pour la ville.',
      imageUrl: 'https://picsum.photos/seed/somba3/400/400',
      categoryId: 'cat-chaussures',
      categoryName: 'Chaussures',
      sellerId: 'seller-1',
      shopName: 'Boutique Kinshasa',
      stock: 0,
      status: 'Actif',
    ),
    const Product(
      id: 'p4',
      name: 'Montre connectée',
      price: 75,
      currency: 'USD',
      description: 'Suivi activité et notifications.',
      imageUrl: 'https://picsum.photos/seed/somba4/400/400',
      categoryId: 'cat-tech',
      categoryName: 'Tech',
      sellerId: 'seller-2',
      shopName: 'Tech Lubumbashi',
      stock: 8,
    ),
  ];
}
