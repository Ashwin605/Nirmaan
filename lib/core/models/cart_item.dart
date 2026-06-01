import '../../core/models/product.dart';

class CartItem {
  const CartItem({
    required this.product,
    required this.supplierId,
    required this.quantity,
  });

  final Product product;
  final String supplierId;
  final int quantity;

  double get lineTotal => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      supplierId: supplierId,
      quantity: quantity ?? this.quantity,
    );
  }
}
