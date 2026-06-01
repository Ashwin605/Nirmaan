import 'package:flutter/material.dart';

enum CustomerOrderStatus {
  pending,
  accepted,
  preparing,
  outForDelivery,
  delivered,
  cancelled,
}

extension CustomerOrderStatusX on CustomerOrderStatus {
  String get label {
    switch (this) {
      case CustomerOrderStatus.pending:
        return 'Pending';
      case CustomerOrderStatus.accepted:
        return 'Accepted';
      case CustomerOrderStatus.preparing:
        return 'Preparing';
      case CustomerOrderStatus.outForDelivery:
        return 'Out For Delivery';
      case CustomerOrderStatus.delivered:
        return 'Delivered';
      case CustomerOrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get backgroundColor {
    switch (this) {
      case CustomerOrderStatus.pending:
        return const Color(0xFFFEF3C7);
      case CustomerOrderStatus.accepted:
        return const Color(0xFFDBEAFE);
      case CustomerOrderStatus.preparing:
        return const Color(0xFFE0E7FF);
      case CustomerOrderStatus.outForDelivery:
        return const Color(0xFFFFEDD5);
      case CustomerOrderStatus.delivered:
        return const Color(0xFFD1FAE5);
      case CustomerOrderStatus.cancelled:
        return const Color(0xFFFEE2E2);
    }
  }

  Color get foregroundColor {
    switch (this) {
      case CustomerOrderStatus.pending:
        return const Color(0xFFB45309);
      case CustomerOrderStatus.accepted:
        return const Color(0xFF1D4ED8);
      case CustomerOrderStatus.preparing:
        return const Color(0xFF4338CA);
      case CustomerOrderStatus.outForDelivery:
        return const Color(0xFFC2410C);
      case CustomerOrderStatus.delivered:
        return const Color(0xFF047857);
      case CustomerOrderStatus.cancelled:
        return const Color(0xFFB91C1C);
    }
  }

  IconData get icon {
    switch (this) {
      case CustomerOrderStatus.pending:
        return Icons.schedule_rounded;
      case CustomerOrderStatus.accepted:
        return Icons.check_circle_outline_rounded;
      case CustomerOrderStatus.preparing:
        return Icons.inventory_2_outlined;
      case CustomerOrderStatus.outForDelivery:
        return Icons.local_shipping_rounded;
      case CustomerOrderStatus.delivered:
        return Icons.check_circle_rounded;
      case CustomerOrderStatus.cancelled:
        return Icons.cancel_outlined;
    }
  }

  bool get isActive =>
      this != CustomerOrderStatus.delivered &&
      this != CustomerOrderStatus.cancelled;
}
