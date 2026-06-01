import '../../../core/config/app_config.dart';
import '../../../core/network/api_client.dart';
import '../../../shared/models/cart_item.dart';
import '../../../shared/models/order.dart';
import '../domain/orders_repository.dart';

class ApiOrdersRepository implements OrdersRepository {
  ApiOrdersRepository(this._client);

  final ApiClient _client;

  @override
  Future<List<Order>> getMyOrders() async {
    final response = await _client.get<dynamic>('/orders/me');
    final list = response.data is Map && response.data['data'] is List
        ? response.data['data'] as List
        : response.data is List
            ? response.data as List
            : <dynamic>[];
    return list
        .whereType<Map>()
        .map((e) => Order.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<Order> createOrder({
    required List<CartItem> items,
    required String deliveryAddress,
    String? notes,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      '/orders',
      data: {
        'items': items
            .map(
              (i) => {
                'productId': i.product.id,
                'quantity': i.quantity,
                'price': i.product.price,
                'name': i.product.name,
              },
            )
            .toList(),
        'deliveryAddress': deliveryAddress,
        'deliveryFee': AppConfig.defaultDeliveryFeeCdf,
        if (notes != null) 'notes': notes,
      },
    );
    return Order.fromJson(response.data!);
  }
}
