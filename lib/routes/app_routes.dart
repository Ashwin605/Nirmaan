import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/models/placed_order.dart';
import '../core/models/user_role.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/otp_screen.dart';
import '../screens/auth/role_selection_screen.dart';
import '../screens/cart/cart_screen.dart';
import '../screens/chat/chat_screen.dart';
import '../screens/checkout/checkout_screen.dart';
import '../screens/checkout/order_confirmation_screen.dart';
import '../screens/categories/category_product_listing_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/orders/order_details_screen.dart';
import '../screens/orders/order_tracking_screen.dart';
import '../screens/profile/address_management_screen.dart';
import '../screens/profile/edit_profile_screen.dart';
import '../screens/profile/help_support_screen.dart';
import '../screens/profile/saved_suppliers_screen.dart';
import '../screens/profile/wishlist_screen.dart';
import '../core/providers/search_provider.dart';
import '../screens/product/product_details_screen.dart';
import '../screens/search/search_screen.dart';
import '../screens/supplier/product_listing_screen.dart';
import '../screens/supplier/supplier_details_screen.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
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
      GoRoute(
        path: '/search',
        builder: (context, state) {
          final query = state.uri.queryParameters['q'];
          return ChangeNotifierProvider(
            create: (_) => SearchProvider(),
            child: SearchScreen(initialQuery: query),
          );
        },
      ),
      GoRoute(
        path: '/category/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return CategoryProductListingScreen(categoryId: id);
        },
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: '/checkout',
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: '/order-confirmation',
        builder: (context, state) {
          final order = state.extra as PlacedOrder?;
          if (order == null) {
            return const Scaffold(
              body: Center(child: Text('Order not found')),
            );
          }
          return OrderConfirmationScreen(order: order);
        },
      ),
      GoRoute(
        path: '/orders/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return OrderDetailsScreen(orderId: id);
        },
      ),
      GoRoute(
        path: '/edit-profile',
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/addresses',
        builder: (context, state) => const AddressManagementScreen(),
      ),
      GoRoute(
        path: '/help-support',
        builder: (context, state) => const HelpSupportScreen(),
      ),
      GoRoute(
        path: '/saved-suppliers',
        builder: (context, state) => const SavedSuppliersScreen(),
      ),
      GoRoute(
        path: '/wishlist',
        builder: (context, state) => const WishlistScreen(),
      ),
      GoRoute(
        path: '/order-tracking',
        builder: (context, state) {
          final order = state.extra as PlacedOrder?;
          if (order == null) {
            return const Scaffold(
              body: Center(child: Text('Order not found')),
            );
          }
          return OrderTrackingScreen(order: order);
        },
      ),
      GoRoute(
        path: '/supplier/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return SupplierDetailsScreen(supplierId: id);
        },
        routes: [
          GoRoute(
            path: 'chat',
            builder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              return ChatScreen(supplierId: id);
            },
          ),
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
  );
}
