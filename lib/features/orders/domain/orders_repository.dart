import '../../../shared/models/cart_item.dart';
import '../../../shared/models/order.dart';

abstract class OrdersRepository {
  Future<List<Order>> getMyOrders();

  Future<Order> createOrder({
    required List<CartItem> items,
    required String deliveryAddress,
    String? notes,
  });
}
