import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:buildmart/core/models/product.dart';
import 'package:buildmart/core/providers/cart_provider.dart';
import 'package:buildmart/core/providers/checkout_provider.dart';
import 'package:buildmart/core/widgets/quantity_selector.dart';
import 'package:buildmart/core/models/user_role.dart';
import 'package:buildmart/screens/auth/login_screen.dart';
import 'package:buildmart/screens/auth/otp_screen.dart';
import 'package:buildmart/screens/auth/role_selection_screen.dart';
import 'package:buildmart/screens/cart/cart_screen.dart';
import 'package:buildmart/screens/checkout/checkout_screen.dart';
import 'package:buildmart/screens/home/home_screen.dart';
import 'package:buildmart/screens/product/product_details_screen.dart';
import 'package:buildmart/screens/splash/splash_screen.dart';
import 'package:buildmart/screens/supplier/product_listing_screen.dart';
import 'package:buildmart/screens/supplier/supplier_details_screen.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Splash screen shows branding and loading indicator',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SplashScreen(),
      ),
    );

    expect(find.text('Nirmaan'), findsOneWidget);
    expect(find.text('Building Materials Marketplace'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Role selection screen shows both roles and navigates to login',
      (WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => const RoleSelectionScreen(),
        ),
        GoRoute(
          path: '/customer-login',
          builder: (context, state) =>
              const LoginScreen(role: UserRole.customer),
        ),
        GoRoute(
          path: '/shop-login',
          builder: (context, state) =>
              const LoginScreen(role: UserRole.shopOwner),
        ),
      ],
      initialLocation: '/login',
    );

    await tester.binding.setSurfaceSize(const Size(390, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Nirmaan'), findsOneWidget);
    expect(find.text('Continue as Customer'), findsOneWidget);
    expect(find.text('Continue as Shop Owner'), findsOneWidget);

    final customerButton = find.text('Continue as Customer');
    await tester.ensureVisible(customerButton);
    await tester.pumpAndSettle();
    await tester.tap(customerButton);
    await tester.pumpAndSettle();

    expect(find.text('Customer Sign In'), findsOneWidget);
  });

  testWidgets('Login screen validates phone and navigates to OTP',
      (WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/customer-login',
          builder: (context, state) =>
              const LoginScreen(role: UserRole.customer),
        ),
        GoRoute(
          path: '/otp',
          builder: (context, state) {
            final phone = state.uri.queryParameters['phone'] ?? '';
            return OtpScreen(phone: phone);
          },
        ),
      ],
      initialLocation: '/customer-login',
    );

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
      ),
    );

    expect(find.text('Customer Sign In'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Phone number is required'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '9876543210');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Verify OTP'), findsOneWidget);
    expect(find.textContaining('9876543210'), findsOneWidget);
  });

  testWidgets('OTP screen verifies code and navigates to home',
      (WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/otp',
          builder: (context, state) {
            final phone = state.uri.queryParameters['phone'] ?? '';
            return OtpScreen(phone: phone);
          },
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomeScreen(),
        ),
      ],
      initialLocation: '/otp?phone=9876543210',
    );

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
      ),
    );

    expect(find.text('Verify OTP'), findsOneWidget);
    expect(find.text('Resend OTP in 01:00'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '123456');
    await tester.tap(find.text('Verify'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    expect(find.text('Find building\nmaterials nearby'), findsOneWidget);
    expect(find.text('Nearby shops'), findsOneWidget);
  });

  testWidgets('Home screen shows main sections and bottom navigation',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(390, 1200)),
          child: const HomeScreen(),
        ),
      ),
    );

    expect(find.text('Find building\nmaterials nearby'), findsOneWidget);
    expect(find.text('Categories'), findsWidgets);
    expect(find.text('Featured shops'), findsOneWidget);
    expect(find.text('Nearby shops'), findsOneWidget);
    expect(find.text('BuildRight Mega Store'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
    await tester.pumpAndSettle();

    expect(find.text('City Cement Depot'), findsOneWidget);
  });

  testWidgets('Supplier details shows profile, products, reviews and actions',
      (WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/supplier/:id',
          builder: (context, state) {
            final id = state.pathParameters['id'] ?? '';
            return SupplierDetailsScreen(supplierId: id);
          },
          routes: [
            GoRoute(
              path: 'products',
              builder: (context, state) {
                final id = state.pathParameters['id'] ?? '';
                return ProductListingScreen(supplierId: id);
              },
              routes: [
                GoRoute(
                  path: ':productId',
                  builder: (context, state) {
                    final supplierId = state.pathParameters['id'] ?? '';
                    final productId = state.pathParameters['productId'] ?? '';
                    return ProductDetailsScreen(
                      supplierId: supplierId,
                      productId: productId,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
      initialLocation: '/supplier/f1',
    );

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
      ),
    );

    expect(find.text('BuildRight Mega Store'), findsWidgets);
    expect(find.text('Products'), findsOneWidget);
    expect(find.text('Call'), findsOneWidget);
    expect(find.text('Chat'), findsOneWidget);

    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();

    expect(find.text('All Products'), findsOneWidget);
    expect(find.text('UltraTech OPC 53'), findsOneWidget);
  });

  testWidgets('Product details supports quantity and add to cart',
      (WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/supplier/:id/products/:productId',
          builder: (context, state) {
            final supplierId = state.pathParameters['id'] ?? '';
            final productId = state.pathParameters['productId'] ?? '';
            return ProductDetailsScreen(
              supplierId: supplierId,
              productId: productId,
            );
          },
        ),
      ],
      initialLocation: '/supplier/f1/products/f1-p1',
    );

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CartProvider(),
        child: MediaQuery(
          data: const MediaQueryData(size: Size(390, 1200)),
          child: MaterialApp.router(routerConfig: router),
        ),
      ),
    );

    expect(find.text('UltraTech OPC 53'), findsWidgets);
    expect(find.text('Specifications'), findsOneWidget);
    expect(find.text('Grade'), findsOneWidget);
    expect(find.text('OPC 53'), findsOneWidget);

    final addButton = find.descendant(
      of: find.byType(QuantitySelector),
      matching: find.byIcon(Icons.add_rounded),
    );
    await tester.ensureVisible(addButton);
    await tester.pumpAndSettle();
    await tester.tap(addButton);
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
    expect(find.text('₹820'), findsOneWidget);

    await tester.tap(find.text('Add to cart'));
    await tester.pumpAndSettle();

    expect(find.text('2 in cart'), findsOneWidget);
    expect(
      find.text('Added 2 × UltraTech OPC 53 to cart'),
      findsOneWidget,
    );
  });

  testWidgets('Cart screen updates quantity, summary and checkout',
      (WidgetTester tester) async {
    final cart = CartProvider();
    final checkout = CheckoutProvider();
    final product = const Product(
      id: 'f1-p1',
      name: 'UltraTech OPC 53',
      price: 410,
      unit: 'bag',
      category: 'Cement',
      icon: Icons.inventory_2_outlined,
      color: Color(0xFF64748B),
    );
    cart.addToCart(product: product, supplierId: 'f1', quantity: 2);

    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/cart',
          builder: (context, state) => const CartScreen(),
        ),
        GoRoute(
          path: '/checkout',
          builder: (context, state) => const CheckoutScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomeScreen(),
        ),
      ],
      initialLocation: '/cart',
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: cart),
          ChangeNotifierProvider.value(value: checkout),
        ],
        child: MediaQuery(
          data: const MediaQueryData(size: Size(390, 1200)),
          child: MaterialApp.router(routerConfig: router),
        ),
      ),
    );

    expect(find.text('UltraTech OPC 53'), findsOneWidget);
    expect(find.text('Order summary'), findsOneWidget);
    expect(find.text('₹820'), findsWidgets);
    expect(find.text('₹49'), findsOneWidget);
    expect(find.text('₹869'), findsOneWidget);

    final addButton = find.descendant(
      of: find.byType(QuantitySelector),
      matching: find.byIcon(Icons.add_rounded),
    );
    await tester.tap(addButton);
    await tester.pumpAndSettle();

    expect(find.text('₹1230'), findsWidgets);
    expect(find.text('Free'), findsOneWidget);

    await tester.tap(find.text('Proceed to checkout'));
    await tester.pumpAndSettle();

    expect(find.text('Delivery address'), findsOneWidget);
    expect(find.text('Payment method'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('UPI'), findsOneWidget);
  });

  testWidgets('Checkout completes order with address and payment selection',
      (WidgetTester tester) async {
    final cart = CartProvider();
    final checkout = CheckoutProvider();
    final product = const Product(
      id: 'f1-p1',
      name: 'UltraTech OPC 53',
      price: 410,
      unit: 'bag',
      category: 'Cement',
      icon: Icons.inventory_2_outlined,
      color: Color(0xFF64748B),
    );
    cart.addToCart(product: product, supplierId: 'f1', quantity: 1);

    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/checkout',
          builder: (context, state) => const CheckoutScreen(),
        ),
        GoRoute(
          path: '/order-confirmation',
          builder: (context, state) {
            final order = state.extra;
            return Scaffold(
              body: Center(
                child: Text(
                  order == null ? 'Missing order' : 'Order confirmed!',
                ),
              ),
            );
          },
        ),
      ],
      initialLocation: '/checkout',
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: cart),
          ChangeNotifierProvider.value(value: checkout),
        ],
        child: MediaQuery(
          data: const MediaQueryData(size: Size(390, 1200)),
          child: MaterialApp.router(routerConfig: router),
        ),
      ),
    );

    await tester.tap(find.text('Site'));
    await tester.pumpAndSettle();

    final codOption = find.text('Cash on Delivery');
    await tester.ensureVisible(codOption);
    await tester.pumpAndSettle();
    await tester.tap(codOption);
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining('Place order'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    expect(find.text('Order confirmed!'), findsOneWidget);
    expect(cart.isEmpty, isTrue);
  });
}
