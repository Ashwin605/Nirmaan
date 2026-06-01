import 'package:buildmart/core/data/order_tracking_mock_data.dart';
import 'package:buildmart/core/models/address.dart';
import 'package:buildmart/core/models/cart_item.dart';
import 'package:buildmart/core/models/payment_method.dart';
import 'package:buildmart/core/models/placed_order.dart';
import 'package:buildmart/core/models/product.dart';
import 'package:buildmart/screens/orders/order_tracking_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

PlacedOrder _sampleOrder() {
  const product = Product(
    id: 'f1-p1',
    name: 'UltraTech OPC 53',
    price: 410,
    unit: 'bag',
    category: 'Cement',
    icon: Icons.inventory_2_outlined,
    color: Color(0xFF64748B),
  );

  return PlacedOrder(
    id: 'BM12345678',
    items: [
      CartItem(product: product, supplierId: 'f1', quantity: 2),
    ],
    address: const Address(
      id: 'addr-1',
      label: 'Home',
      name: 'Ashwin Kumar',
      phone: '9876543210',
      line1: '42, Koramangala',
      city: 'Bengaluru',
      pincode: '560034',
      isDefault: true,
    ),
    paymentMethod: PaymentMethod.upi,
    subtotal: 820,
    deliveryFee: 49,
    total: 869,
    placedAt: DateTime(2026, 6, 1, 10, 30),
  );
}

void main() {
  testWidgets('Order tracking shows complete UI with live updates',
      (WidgetTester tester) async {
    final order = _sampleOrder();

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(390, 1200)),
        child: MaterialApp(
          home: OrderTrackingScreen(order: order),
        ),
      ),
    );

    expect(find.text('Track order'), findsOneWidget);
    expect(find.text('Order summary'), findsOneWidget);
    expect(find.text('BM12345678'), findsOneWidget);
    expect(find.text('₹869'), findsOneWidget);
    expect(find.text('2'), findsWidgets);
    expect(
      find.text(OrderTrackingMockData.estimatedDelivery(order)),
      findsOneWidget,
    );
    expect(find.text('Current status'), findsOneWidget);
    expect(find.text('Live'), findsOneWidget);
    expect(find.text('Live map preview'), findsOneWidget);
    expect(find.text('Delivery timeline'), findsOneWidget);
    expect(find.text('Order placed'), findsWidgets);
    expect(find.text('Call Support'), findsOneWidget);
    expect(find.text('Message Support'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);
    expect(find.text('Delivery address'), findsOneWidget);

    await tester.pump(const Duration(seconds: 4));
    await tester.pump();

    expect(find.text('Order confirmed'), findsWidgets);
  });
}
