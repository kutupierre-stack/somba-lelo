import '../../../core/config/app_config.dart';
import '../../../shared/models/cart_item.dart';
import '../../../shared/models/order.dart';
import '../domain/orders_repository.dart';

class MockOrdersRepository implements OrdersRepository {
  final List<Order> _orders = [];

  @override
  Future<List<Order>> getMyOrders() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return List<Order>.from(_orders.reversed);
  }

  @override
  Future<Order> createOrder({
    required List<CartItem> items,
    required String deliveryAddress,
    String? notes,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final subtotal = items.fold<num>(0, (sum, i) => sum + i.lineTotal);
    final deliveryFee = AppConfig.defaultDeliveryFeeCdf;
    final order = Order(
      id: 'order-${DateTime.now().millisecondsSinceEpoch}',
      orderNumber: 'CMD-${DateTime.now().millisecondsSinceEpoch}',
      status: 'Non assigné',
      items: items
          .map(
            (i) => OrderItem(
              productId: i.product.id,
              name: i.product.name,
              quantity: i.quantity,
              unitPrice: i.product.price,
              imageUrl: i.product.imageUrl,
            ),
          )
          .toList(),
      total: subtotal + deliveryFee,
      currency: 'CDF',
      createdAt: DateTime.now(),
      deliveryFee: deliveryFee,
    );
    _orders.add(order);
    return order;
  }
}
