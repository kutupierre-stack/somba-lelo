import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../shared/models/cart_item.dart';
import '../../../shared/models/product.dart';

const _cartStorageKey = 'somba_lelo_cart';

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(CartNotifier.new);

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() {
    _loadFromStorage();
    return [];
  }

  Future<void> _loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cartStorageKey);
    if (raw == null) return;
    try {
      final list = jsonDecode(raw) as List;
      state = list
          .whereType<Map>()
          .map((e) => CartItem.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (_) {
      state = [];
    }
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _cartStorageKey,
      jsonEncode(state.map((e) => e.toJson()).toList()),
    );
  }

  int quantityFor(String productId) {
    final item = state.where((i) => i.product.id == productId).firstOrNull;
    return item?.quantity ?? 0;
  }

  Future<String?> addProduct(Product product, {int quantity = 1}) async {
    if (!product.isAvailable) {
      return 'Ce produit n\'est plus disponible en stock';
    }

    final existing = state.indexWhere((i) => i.product.id == product.id);
    if (existing >= 0) {
      final current = state[existing];
      final newQty = current.quantity + quantity;
      if (newQty > product.stock) {
        return 'Stock insuffisant (${product.stock} disponible(s))';
      }
      final updated = [...state];
      updated[existing] = current.copyWith(quantity: newQty);
      state = updated;
    } else {
      if (quantity > product.stock) {
        return 'Stock insuffisant (${product.stock} disponible(s))';
      }
      state = [...state, CartItem(product: product, quantity: quantity)];
    }
    await _persist();
    return null;
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    if (quantity <= 0) {
      await removeProduct(productId);
      return;
    }
    state = [
      for (final item in state)
        if (item.product.id == productId)
          item.copyWith(quantity: quantity)
        else
          item,
    ];
    await _persist();
  }

  Future<void> removeProduct(String productId) async {
    state = state.where((i) => i.product.id != productId).toList();
    await _persist();
  }

  Future<void> clear() async {
    state = [];
    await _persist();
  }

  num get subtotal => state.fold<num>(0, (sum, i) => sum + i.lineTotal);

  int get itemCount => state.fold<int>(0, (sum, i) => sum + i.quantity);
}

final cartItemCountProvider = Provider<int>((ref) {
  return ref.watch(cartProvider).fold<int>(0, (sum, i) => sum + i.quantity);
});
