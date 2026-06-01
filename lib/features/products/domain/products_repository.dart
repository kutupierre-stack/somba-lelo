import '../../../shared/models/product.dart';
import '../../../shared/models/shop.dart';

abstract class ProductsRepository {
  Future<List<Product>> getProducts({
    String? categoryId,
    String? search,
    String? sellerId,
  });

  Future<Product> getProductById(String id);

  Future<Shop> getShopById(String id);

  Future<List<Product>> getProductsByShop(String shopId);
}
