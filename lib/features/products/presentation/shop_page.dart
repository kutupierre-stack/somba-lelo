import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/repository_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/product.dart';
import '../../../shared/models/shop.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/product_card.dart';
import '../../../shared/widgets/somba_app_bar.dart';
import '../../../shared/widgets/somba_footer.dart';
import '../../cart/providers/cart_provider.dart';

class ShopPage extends ConsumerWidget {
  const ShopPage({super.key, required this.shopId});

  final String shopId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(productsRepositoryProvider);
    final future = Future.wait([
      repo.getShopById(shopId),
      repo.getProductsByShop(shopId),
    ]).then((r) => (r[0] as Shop, r[1] as List<Product>));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const SombaAppBar(showBackButton: true, title: 'Boutique'),
      body: FutureBuilder<(Shop, List<Product>)>(
        future: future,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const LoadingView(message: 'Chargement de la boutique...');
          }
          final (shop, products) = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: AppColors.heroGradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        shop.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (shop.description != null) ...[
                        const SizedBox(height: 8),
                        Text(shop.description!),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    '${products.length} produit(s)',
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                ),
                SizedBox(
                  height: 340,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return SombaProductCard(
                        product: product,
                        onTap: () => context.push('/product/${product.id}'),
                        onViewMore: () =>
                            context.push('/product/${product.id}'),
                        onBuy: () async {
                          final err = await ref
                              .read(cartProvider.notifier)
                              .addProduct(product);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(err ?? 'Ajouté au panier'),
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),
                ),
                const SombaFooter(),
              ],
            ),
          );
        },
      ),
    );
  }
}
