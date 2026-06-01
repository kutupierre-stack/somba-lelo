import '../../../core/data/mock_data.dart';
import '../../../core/network/api_exception.dart';
import '../../../shared/models/product.dart';
import '../../../shared/models/shop.dart';
import '../domain/products_repository.dart';

class MockProductsRepository implements ProductsRepository {
  @override
  Future<List<Product>> getProducts({
    String? categoryId,
    String? search,
    String? sellerId,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    var list = List<Product>.from(MockData.products);

    if (categoryId != null && categoryId != 'all') {
      list = list.where((p) => p.categoryId == categoryId).toList();
    }
    if (sellerId != null) {
      list = list.where((p) => p.sellerId == sellerId).toList();
    }
    if (search != null && search.trim().isNotEmpty) {
      final q = search.toLowerCase();
      list = list
          .where(
            (p) =>
                p.name.toLowerCase().contains(q) ||
                (p.description?.toLowerCase().contains(q) ?? false),
          )
          .toList();
    }
    return list;
  }

  @override
  Future<Product> getProductById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return MockData.products.firstWhere(
      (p) => p.id == id,
      orElse: () => throw ApiException(message: 'Produit introuvable'),
    );
  }

  @override
  Future<Shop> getShopById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (id == MockData.demoShop.id) return MockData.demoShop;
    throw ApiException(message: 'Boutique introuvable');
  }

  @override
  Future<List<Product>> getProductsByShop(String shopId) async {
    final shop = await getShopById(shopId);
    return getProducts(sellerId: shop.sellerId);
  }
}
