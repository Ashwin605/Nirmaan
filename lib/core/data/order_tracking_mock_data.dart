import '../models/placed_order.dart';

class OrderTrackingMockData {
  static const supportPhone = '+91 1800 123 4567';

  static String estimatedDelivery(PlacedOrder order) {
    final eta = order.placedAt.add(const Duration(hours: 4));
    final hour = eta.hour % 12 == 0 ? 12 : eta.hour % 12;
    final minute = eta.minute.toString().padLeft(2, '0');
    final period = eta.hour >= 12 ? 'PM' : 'AM';
    return 'Today by $hour:$minute $period';
  }

  static String primarySupplierId(PlacedOrder order) {
    if (order.items.isEmpty) return 'f1';
    return order.items.first.supplierId;
  }
}
