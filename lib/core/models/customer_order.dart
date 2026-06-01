import 'placed_order.dart';
import 'customer_order_status.dart';

class CustomerOrder {
  const CustomerOrder({
    required this.id,
    required this.orderNumber,
    required this.supplierId,
    required this.supplierName,
    required this.status,
    required this.placedOrder,
    required this.estimatedDelivery,
  });

  final String id;
  final String orderNumber;
  final String supplierId;
  final String supplierName;
  final CustomerOrderStatus status;
  final PlacedOrder placedOrder;
  final String estimatedDelivery;

  DateTime get placedAt => placedOrder.placedAt;
  double get total => placedOrder.total;
  int get totalItems => placedOrder.itemCount;

  String get formattedDate {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final d = placedAt;
    return '${d.day.toString().padLeft(2, '0')} ${months[d.month - 1]} ${d.year}';
  }

  String get formattedAmount => '₹${_formatIndianAmount(total)}';

  static String _formatIndianAmount(double value) {
    final rounded = value.round();
    final s = rounded.toString();
    if (s.length <= 3) return s;
    final lastThree = s.substring(s.length - 3);
    var rest = s.substring(0, s.length - 3);
    final parts = <String>[];
    while (rest.length > 2) {
      parts.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) parts.insert(0, rest);
    return '${parts.join(',')},$lastThree';
  }
}
