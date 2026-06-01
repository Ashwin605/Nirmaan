import 'package:flutter/material.dart';

enum OrderTrackingStatus {
  placed,
  confirmed,
  packed,
  outForDelivery,
  delivered,
}

extension OrderTrackingStatusX on OrderTrackingStatus {
  String get label {
    switch (this) {
      case OrderTrackingStatus.placed:
        return 'Order placed';
      case OrderTrackingStatus.confirmed:
        return 'Order confirmed';
      case OrderTrackingStatus.packed:
        return 'Being packed';
      case OrderTrackingStatus.outForDelivery:
        return 'Out for delivery';
      case OrderTrackingStatus.delivered:
        return 'Delivered';
    }
  }

  IconData get icon {
    switch (this) {
      case OrderTrackingStatus.placed:
        return Icons.receipt_long_rounded;
      case OrderTrackingStatus.confirmed:
        return Icons.verified_rounded;
      case OrderTrackingStatus.packed:
        return Icons.inventory_2_outlined;
      case OrderTrackingStatus.outForDelivery:
        return Icons.local_shipping_rounded;
      case OrderTrackingStatus.delivered:
        return Icons.home_rounded;
    }
  }
}

class OrderTrackingStep {
  const OrderTrackingStep({
    required this.status,
    required this.title,
    required this.subtitle,
    this.timestamp,
    this.isCompleted = false,
    this.isActive = false,
  });

  final OrderTrackingStatus status;
  final String title;
  final String subtitle;
  final DateTime? timestamp;
  final bool isCompleted;
  final bool isActive;

  OrderTrackingStep copyWith({
    DateTime? timestamp,
    bool? isCompleted,
    bool? isActive,
  }) {
    return OrderTrackingStep(
      status: status,
      title: title,
      subtitle: subtitle,
      timestamp: timestamp ?? this.timestamp,
      isCompleted: isCompleted ?? this.isCompleted,
      isActive: isActive ?? this.isActive,
    );
  }
}
