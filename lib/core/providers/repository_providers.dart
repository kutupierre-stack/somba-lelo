import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/data/api_auth_repository.dart';
import '../../features/auth/data/mock_auth_repository.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/orders/data/api_orders_repository.dart';
import '../../features/orders/data/mock_orders_repository.dart';
import '../../features/orders/domain/orders_repository.dart';
import '../../features/products/data/api_products_repository.dart';
import '../../features/products/data/mock_products_repository.dart';
import '../../features/products/domain/products_repository.dart';
import '../config/app_config.dart';
import '../network/api_client.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (AppConfig.useMockRepositories) {
    return MockAuthRepository();
  }
  return ApiAuthRepository(ref.watch(apiClientProvider));
});

final productsRepositoryProvider = Provider<ProductsRepository>((ref) {
  if (AppConfig.useMockRepositories) {
    return MockProductsRepository();
  }
  return ApiProductsRepository(ref.watch(apiClientProvider));
});

final ordersRepositoryProvider = Provider<OrdersRepository>((ref) {
  if (AppConfig.useMockRepositories) {
    return MockOrdersRepository();
  }
  return ApiOrdersRepository(ref.watch(apiClientProvider));
});
