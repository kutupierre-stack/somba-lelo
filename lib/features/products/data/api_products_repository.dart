import '../../../core/network/api_client.dart';
import '../../../shared/models/product.dart';
import '../../../shared/models/shop.dart';
import '../domain/products_repository.dart';

class ApiProductsRepository implements ProductsRepository {
  ApiProductsRepository(this._client);

  final ApiClient _client;

  @override
  Future<List<Product>> getProducts({
    String? categoryId,
    String? search,
    String? sellerId,
  }) async {
    final response = await _client.get<dynamic>(
      '/products',
      queryParameters: {
        if (categoryId != null && categoryId != 'all') 'categoryId': categoryId,
        if (search != null && search.isNotEmpty) 'search': search,
        if (sellerId != null) 'sellerId': sellerId,
      },
    );
    return _parseList(response.data);
  }

  @override
  Future<Product> getProductById(String id) async {
    final response = await _client.get<Map<String, dynamic>>('/products/$id');
    return Product.fromJson(response.data!);
  }

  @override
  Future<Shop> getShopById(String id) async {
    final response = await _client.get<Map<String, dynamic>>('/shops/$id');
    return Shop.fromJson(response.data!);
  }

  @override
  Future<List<Product>> getProductsByShop(String shopId) async {
    final response = await _client.get<dynamic>('/shops/$shopId/products');
    return _parseList(response.data);
  }

  List<Product> _parseList(dynamic data) {
    final list = data is Map && data['data'] is List
        ? data['data'] as List
        : data is List
            ? data
            : <dynamic>[];
    return list
        .whereType<Map>()
        .map((e) => Product.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
