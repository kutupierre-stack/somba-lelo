import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/repository_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/product.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/product_card.dart';
import '../../../shared/widgets/somba_app_bar.dart';
import '../../../shared/widgets/somba_footer.dart';
import '../../cart/providers/cart_provider.dart';
import '../widgets/hero_section.dart';
import '../widgets/search_filter_bar.dart';
import '../widgets/security_section.dart';
import '../widgets/testimonials_section.dart';

final _homeProductsProvider = FutureProvider.autoDispose((ref) {
  return ref.read(productsRepositoryProvider).getProducts();
});

/// Page d'accueil — structure identique à `Home.js` + sections.
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final _scrollController = ScrollController();
  final _productsSectionKey = GlobalKey();

  String _selectedCategoryId = 'all';
  String _searchQuery = '';

  static const _categories = [
    CategoryOption(id: 'all', name: 'Toutes les catégories'),
    CategoryOption(id: 'cat-mode', name: 'Mode'),
    CategoryOption(id: 'cat-accessoires', name: 'Accessoires'),
    CategoryOption(id: 'cat-chaussures', name: 'Chaussures'),
    CategoryOption(id: 'cat-tech', name: 'Tech'),
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToProducts() {
    final ctx = _productsSectionKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  List<Product> _filterProducts(List<Product> all) {
    var list = all;

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list
          .where(
            (p) =>
                p.name.toLowerCase().contains(q) ||
                (p.description?.toLowerCase().contains(q) ?? false) ||
                p.displayCategory.toLowerCase().contains(q),
          )
          .toList();
    }

    if (_selectedCategoryId != 'all') {
      final catName = _categories
          .firstWhere((c) => c.id == _selectedCategoryId)
          .name;
      list = list
          .where(
            (p) =>
                p.categoryId == _selectedCategoryId ||
                p.displayCategory.toLowerCase() == catName.toLowerCase(),
          )
          .toList();
    }

    return list;
  }

  Map<String, List<Product>> _groupByCategory(List<Product> products) {
    final map = <String, List<Product>>{};
    for (final p in products) {
      final cat = p.displayCategory;
      map.putIfAbsent(cat, () => []).add(p);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(_homeProductsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const SombaAppBar(),
      body: productsAsync.when(
        loading: () => const LoadingView(message: 'Chargement des produits...'),
        error: (e, _) => Center(child: Text('Erreur: $e')),
        data: (allProducts) {
          final filtered = _filterProducts(allProducts);
          final grouped = _groupByCategory(filtered);

          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(_homeProductsProvider),
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: HeroSection(onDiscoverProducts: _scrollToProducts),
                ),
                SliverToBoxAdapter(
                  child: SearchFilterBar(
                    categories: _categories,
                    selectedCategoryId: _selectedCategoryId,
                    searchQuery: _searchQuery,
                    onCategoryChanged: (id) {
                      setState(() {
                        _selectedCategoryId = id;
                        _searchQuery = '';
                      });
                      _scrollToProducts();
                    },
                    onSearchChanged: (q) => setState(() => _searchQuery = q),
                  ),
                ),
                SliverToBoxAdapter(
                  key: _productsSectionKey,
                  child: _productsHeader(filtered.length),
                ),
                if (grouped.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Text(
                          'Aucun produit trouvé',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  ...grouped.entries.map(
                    (entry) => SliverToBoxAdapter(
                      child: _CategoryRow(
                        category: entry.key,
                        products: entry.value,
                        onAddToCart: _addToCart,
                      ),
                    ),
                  ),
                const SliverToBoxAdapter(child: TestimonialsSection()),
                const SliverToBoxAdapter(child: SecuritySection()),
                SliverToBoxAdapter(
                  child: SombaFooter(onScrollToProducts: _scrollToProducts),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _productsHeader(int count) {
    String title = 'Produits populaires';
    if (_searchQuery.isNotEmpty) {
      title = 'Résultats pour « $_searchQuery »';
    } else if (_selectedCategoryId != 'all') {
      final name =
          _categories.firstWhere((c) => c.id == _selectedCategoryId).name;
      title = name;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            '$count produit(s)',
            style: const TextStyle(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Future<void> _addToCart(Product product) async {
    final error = await ref.read(cartProvider.notifier).addProduct(product);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(error ?? '${product.name} ajouté au panier'),
        backgroundColor: error != null ? AppColors.error : AppColors.success,
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({
    required this.category,
    required this.products,
    required this.onAddToCart,
  });

  final String category;
  final List<Product> products;
  final void Function(Product) onAddToCart;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Text(
            category,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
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
                onViewMore: () => context.push('/product/${product.id}'),
                onBuy: () => onAddToCart(product),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
