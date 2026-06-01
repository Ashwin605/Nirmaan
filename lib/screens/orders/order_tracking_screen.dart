import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/order_tracking_mock_data.dart';
import '../../core/models/placed_order.dart';
import '../../core/providers/order_tracking_provider.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/custom_bottom_nav.dart';
import '../../core/widgets/order_map_placeholder.dart';
import '../../core/widgets/order_status_card.dart';
import '../../core/widgets/order_summary_card.dart';
import '../../core/widgets/order_support_actions.dart';
import '../../core/widgets/order_timeline.dart';
import '../../core/widgets/section_header.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key, required this.order});

  final PlacedOrder order;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OrderTrackingProvider(order),
      child: _OrderTrackingView(order: order),
    );
  }
}

class _OrderTrackingView extends StatelessWidget {
  const _OrderTrackingView({required this.order});

  final PlacedOrder order;

  static const _navItems = [
    CustomBottomNavItem(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    CustomBottomNavItem(
      label: 'Categories',
      icon: Icons.grid_view_outlined,
      activeIcon: Icons.grid_view_rounded,
    ),
    CustomBottomNavItem(
      label: 'Orders',
      icon: Icons.receipt_long_outlined,
      activeIcon: Icons.receipt_long_rounded,
    ),
    CustomBottomNavItem(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  void _onNavTap(BuildContext context, int index) {
    if (index == 2) return;
    context.go('/home');
  }

  void _callSupport(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text('Calling ${OrderTrackingMockData.supportPhone}'),
      ),
    );
  }

  void _messageSupport(BuildContext context) {
    final supplierId = OrderTrackingMockData.primarySupplierId(order);
    context.push('/supplier/$supplierId/chat');
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);
    final estimatedDelivery = OrderTrackingMockData.estimatedDelivery(order);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Track order',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Consumer<OrderTrackingProvider>(
        builder: (context, tracking, _) {
          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  8,
                  horizontalPadding,
                  16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OrderSummaryCard(
                      order: order,
                      estimatedDelivery: estimatedDelivery,
                    ),
                    const SizedBox(height: 16),
                    OrderStatusCard(tracking: tracking),
                    const SizedBox(height: 16),
                    const SectionHeader(title: 'Live map'),
                    const SizedBox(height: 12),
                    OrderMapPlaceholder(isLive: !tracking.isDelivered),
                    const SizedBox(height: 16),
                    OrderTimeline(steps: tracking.steps),
                    const SizedBox(height: 16),
                    _DeliveryAddressCard(order: order),
                    const SizedBox(height: 16),
                    OrderSupportActions(
                      onCallSupport: () => _callSupport(context),
                      onMessageSupport: () => _messageSupport(context),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: 2,
        items: _navItems,
        onTap: (index) => _onNavTap(context, index),
      ),
    );
  }
}

class _DeliveryAddressCard extends StatelessWidget {
  const _DeliveryAddressCard({required this.order});

  final PlacedOrder order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Delivery address',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${order.address.label} · ${order.address.name}',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            order.address.fullAddress,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.text.withValues(alpha: 0.7),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '+91 ${order.address.phone}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.text.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
