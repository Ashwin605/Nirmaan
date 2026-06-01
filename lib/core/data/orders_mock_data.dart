import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/address.dart';
import '../models/cart_item.dart';
import '../models/customer_order.dart';
import '../models/customer_order_status.dart';
import '../models/payment_method.dart';
import '../models/placed_order.dart';
import '../models/product.dart';

class OrdersMockData {
  static final List<CustomerOrder> orders = [
    _buildOrder(
      id: 'order-1',
      orderNumber: 'NM202600125',
      supplierId: 'n1',
      supplierName: 'Sri Lakshmi Cement Depot',
      status: CustomerOrderStatus.outForDelivery,
      estimatedDelivery: 'Today 4 PM',
      placedAt: DateTime(2026, 6, 1, 9, 15),
      items: const [
        _ItemSpec(
          productId: 'n1-p1',
          name: 'ACC Gold Cement',
          price: 388,
          quantity: 40,
        ),
        _ItemSpec(
          productId: 'n1-p2',
          name: 'Ambuja Plus Cement',
          price: 402,
          quantity: 5,
        ),
        _ItemSpec(
          productId: 'n1-p3',
          name: 'Ready Mix Plaster',
          price: 420,
          quantity: 2,
        ),
      ],
      subtotal: 18500,
      deliveryFee: 0,
    ),
    _buildOrder(
      id: 'order-2',
      orderNumber: 'NM202600118',
      supplierId: 'f1',
      supplierName: 'BuildRight Mega Store',
      status: CustomerOrderStatus.preparing,
      estimatedDelivery: 'Today 7 PM',
      placedAt: DateTime(2026, 5, 31, 14, 20),
      items: const [
        _ItemSpec(
          productId: 'f1-p2',
          name: 'JSW NeoSteel TMT',
          price: 72,
          quantity: 50,
        ),
        _ItemSpec(
          productId: 'f1-p3',
          name: 'Kajaria Vitrified Tile',
          price: 58,
          quantity: 20,
        ),
      ],
      subtotal: 4760,
      deliveryFee: 99,
    ),
    _buildOrder(
      id: 'order-3',
      orderNumber: 'NM202600104',
      supplierId: 'n2',
      supplierName: 'Steel World',
      status: CustomerOrderStatus.accepted,
      estimatedDelivery: 'Tomorrow 11 AM',
      placedAt: DateTime(2026, 5, 30, 11, 0),
      items: const [
        _ItemSpec(
          productId: 'p2',
          name: 'TMT Steel 12mm',
          price: 68,
          quantity: 100,
          icon: Icons.construction_outlined,
          color: Color(0xFF475569),
        ),
      ],
      subtotal: 6800,
      deliveryFee: 149,
    ),
    _buildOrder(
      id: 'order-4',
      orderNumber: 'NM202600091',
      supplierId: 'f3',
      supplierName: 'ProBuild Hardware',
      status: CustomerOrderStatus.pending,
      estimatedDelivery: 'Pending confirmation',
      placedAt: DateTime(2026, 5, 29, 16, 45),
      items: const [
        _ItemSpec(
          productId: 'f3-p3',
          name: 'Stainless Hinges Set',
          price: 320,
          quantity: 4,
          icon: Icons.handyman_rounded,
          color: Color(0xFFEF4444),
        ),
        _ItemSpec(
          productId: 'f3-p1',
          name: 'Copper Wire 2.5mm',
          price: 1850,
          quantity: 1,
          icon: Icons.cable_rounded,
          color: Color(0xFFF59E0B),
        ),
      ],
      subtotal: 3130,
      deliveryFee: 49,
    ),
    _buildOrder(
      id: 'order-5',
      orderNumber: 'NM202600078',
      supplierId: 'n3',
      supplierName: 'Tile Palace',
      status: CustomerOrderStatus.delivered,
      estimatedDelivery: 'Delivered 28 May',
      placedAt: DateTime(2026, 5, 28, 10, 30),
      items: const [
        _ItemSpec(
          productId: 'p3',
          name: 'Vitrified Floor Tile',
          price: 52,
          quantity: 80,
          icon: Icons.grid_view_rounded,
          color: Color(0xFF0EA5E9),
        ),
      ],
      subtotal: 4160,
      deliveryFee: 0,
    ),
    _buildOrder(
      id: 'order-6',
      orderNumber: 'NM202600062',
      supplierId: 'n4',
      supplierName: 'Rainbow Paints',
      status: CustomerOrderStatus.delivered,
      estimatedDelivery: 'Delivered 26 May',
      placedAt: DateTime(2026, 5, 26, 13, 10),
      items: const [
        _ItemSpec(
          productId: 'p4',
          name: 'Exterior Emulsion',
          price: 285,
          quantity: 6,
          icon: Icons.format_paint_outlined,
          color: Color(0xFF8B5CF6),
        ),
      ],
      subtotal: 1710,
      deliveryFee: 49,
    ),
    _buildOrder(
      id: 'order-7',
      orderNumber: 'NM202600051',
      supplierId: 'n5',
      supplierName: 'Aqua Flow Plumbing',
      status: CustomerOrderStatus.cancelled,
      estimatedDelivery: 'Cancelled',
      placedAt: DateTime(2026, 5, 25, 9, 0),
      items: const [
        _ItemSpec(
          productId: 'p5',
          name: 'PVC Pipe 2 inch',
          price: 145,
          quantity: 12,
          icon: Icons.plumbing_outlined,
          color: Color(0xFF06B6D4),
        ),
      ],
      subtotal: 1740,
      deliveryFee: 49,
    ),
  ];

  static const _defaultAddress = Address(
    id: 'addr-home',
    label: 'Home',
    name: 'Ashwin Kumar',
    phone: '9876543210',
    line1: '42, 5th Block, Koramangala',
    city: 'Bengaluru',
    pincode: '560034',
    isDefault: true,
  );

  static CustomerOrder? getById(String id) {
    for (final order in orders) {
      if (order.id == id) return order;
    }
    return null;
  }

  static CustomerOrder _buildOrder({
    required String id,
    required String orderNumber,
    required String supplierId,
    required String supplierName,
    required CustomerOrderStatus status,
    required String estimatedDelivery,
    required DateTime placedAt,
    required List<_ItemSpec> items,
    required double subtotal,
    required double deliveryFee,
  }) {
    final cartItems = items
        .map(
          (spec) => CartItem(
            product: Product(
              id: spec.productId,
              name: spec.name,
              price: spec.price,
              unit: spec.unit,
              category: spec.category,
              icon: spec.icon,
              color: spec.color,
            ),
            supplierId: supplierId,
            quantity: spec.quantity,
          ),
        )
        .toList();

    return CustomerOrder(
      id: id,
      orderNumber: orderNumber,
      supplierId: supplierId,
      supplierName: supplierName,
      status: status,
      estimatedDelivery: estimatedDelivery,
      placedOrder: PlacedOrder(
        id: orderNumber,
        items: cartItems,
        address: _defaultAddress,
        paymentMethod: PaymentMethod.upi,
        subtotal: subtotal,
        deliveryFee: deliveryFee,
        total: subtotal + deliveryFee,
        placedAt: placedAt,
      ),
    );
  }
}

class _ItemSpec {
  const _ItemSpec({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    this.unit = 'unit',
    this.category = 'Materials',
    this.icon = Icons.inventory_2_outlined,
    this.color = AppColors.primary,
  });

  final String productId;
  final String name;
  final double price;
  final int quantity;
  final String unit;
  final String category;
  final IconData icon;
  final Color color;
}
