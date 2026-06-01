import 'address.dart';
import 'cart_item.dart';
import 'payment_method.dart';

class PlacedOrder {
  const PlacedOrder({
    required this.id,
    required this.items,
    required this.address,
    required this.paymentMethod,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.placedAt,
  });

  final String id;
  final List<CartItem> items;
  final Address address;
  final PaymentMethod paymentMethod;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final DateTime placedAt;

  int get itemCount =>
      items.fold(0, (total, item) => total + item.quantity);
}
