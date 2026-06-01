import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  static const double _deliveryFee = 49;
  static const double _freeDeliveryThreshold = 999;

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get totalQuantity =>
      _items.fold(0, (total, item) => total + item.quantity);

  double get subtotal =>
      _items.fold(0, (total, item) => total + item.lineTotal);

  double get deliveryFee =>
      isEmpty ? 0 : (subtotal >= _freeDeliveryThreshold ? 0 : _deliveryFee);

  double get total => subtotal + deliveryFee;

  int quantityForProduct(String productId, String supplierId) {
    final item = _findItem(productId, supplierId);
    return item?.quantity ?? 0;
  }

  void addToCart({
    required Product product,
    required String supplierId,
    required int quantity,
  }) {
    if (quantity <= 0 || !product.inStock) return;

    final existing = _findItem(product.id, supplierId);
    if (existing != null) {
      final index = _items.indexOf(existing);
      _items[index] = existing.copyWith(quantity: existing.quantity + quantity);
    } else {
      _items.add(
        CartItem(
          product: product,
          supplierId: supplierId,
          quantity: quantity,
        ),
      );
    }
    notifyListeners();
  }

  void updateQuantity({
    required String productId,
    required String supplierId,
    required int quantity,
  }) {
    if (quantity <= 0) {
      removeItem(productId: productId, supplierId: supplierId);
      return;
    }

    final existing = _findItem(productId, supplierId);
    if (existing == null) return;

    final index = _items.indexOf(existing);
    _items[index] = existing.copyWith(quantity: quantity);
    notifyListeners();
  }

  void removeItem({
    required String productId,
    required String supplierId,
  }) {
    _items.removeWhere(
      (item) =>
          item.product.id == productId && item.supplierId == supplierId,
    );
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  CartItem? _findItem(String productId, String supplierId) {
    for (final item in _items) {
      if (item.product.id == productId && item.supplierId == supplierId) {
        return item;
      }
    }
    return null;
  }
}
