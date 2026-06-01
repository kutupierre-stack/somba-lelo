import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/repository_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/product.dart';
import '../../../shared/utils/currency_formatter.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/somba_app_bar.dart';
import '../../../shared/widgets/somba_footer.dart';
import '../../cart/providers/cart_provider.dart';

final _productDetailProvider =
    FutureProvider.autoDispose.family<Product, String>((ref, id) {
  return ref.read(productsRepositoryProvider).getProductById(id);
});

class ProductDetailPage extends ConsumerStatefulWidget {
  const ProductDetailPage({super.key, required this.productId});

  final String productId;

  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends ConsumerState<ProductDetailPage> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final productAsync = ref.watch(_productDetailProvider(widget.productId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: SombaAppBar(
        showBackButton: true,
        title: productAsync.value?.name ?? 'Produit',
      ),
      body: productAsync.when(
        loading: () => const LoadingView(),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (product) => SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (product.imageUrl != null)
                Image.network(
                  product.imageUrl!,
                  height: 280,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        product.displayCategory,
                        style: const TextStyle(
                          color: AppColors.primary700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (product.brand != null) ...[
                      const SizedBox(height: 4),
                      Text('Marque: ${product.brand}'),
                    ],
                    const SizedBox(height: 12),
                    Text(
                      formatPrice(product.price, currency: product.currency),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Stock: ${product.stock}',
                      style: TextStyle(
                        color: product.isAvailable
                            ? AppColors.success
                            : AppColors.error,
                      ),
                    ),
                    if (product.description != null) ...[
                      const SizedBox(height: 16),
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(product.description!),
                    ],
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Text('Quantité: '),
                        IconButton(
                          onPressed: _quantity > 1
                              ? () => setState(() => _quantity--)
                              : null,
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('$_quantity'),
                        IconButton(
                          onPressed: _quantity < product.stock
                              ? () => setState(() => _quantity++)
                              : null,
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: product.isAvailable
                            ? () => _addToCart(product)
                            : null,
                        icon: const Icon(Icons.shopping_cart),
                        label: const Text('Ajouter au panier'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary600,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                    if (product.sellerId != null) ...[
                      const SizedBox(height: 12),
                      TextButton.icon(
                        onPressed: () =>
                            context.push('/shop/${product.sellerId}'),
                        icon: const Icon(Icons.store, color: AppColors.river),
                        label: const Text(
                          'Voir la boutique',
                          style: TextStyle(color: AppColors.river),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    _trustRow(Icons.local_shipping_outlined, 'Livraison suivie'),
                    _trustRow(Icons.shield_outlined, 'Paiement sécurisé'),
                    _trustRow(Icons.inventory_2_outlined, 'Stock vérifié'),
                  ],
                ),
              ),
              const SombaFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _trustRow(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary600, size: 20),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }

  Future<void> _addToCart(Product product) async {
    for (var i = 0; i < _quantity; i++) {
      final err = await ref.read(cartProvider.notifier).addProduct(product);
      if (err != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(err), backgroundColor: AppColors.error),
        );
        return;
      }
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$_quantity produit(s) ajouté(s) au panier'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }
}
