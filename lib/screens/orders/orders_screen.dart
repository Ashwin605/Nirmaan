import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/orders_mock_data.dart';
import '../../core/models/customer_order.dart';
import '../../core/models/customer_order_status.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/home_search_bar.dart';
import '../../core/widgets/order_card.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  static const _tabs = <_OrderTab>[
    _OrderTab(label: 'All', status: null),
    _OrderTab(label: 'Pending', status: CustomerOrderStatus.pending),
    _OrderTab(label: 'Accepted', status: CustomerOrderStatus.accepted),
    _OrderTab(label: 'Preparing', status: CustomerOrderStatus.preparing),
    _OrderTab(
      label: 'Out For Delivery',
      status: CustomerOrderStatus.outForDelivery,
    ),
    _OrderTab(label: 'Delivered', status: CustomerOrderStatus.delivered),
    _OrderTab(label: 'Cancelled', status: CustomerOrderStatus.cancelled),
  ];

  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  int _selectedTabIndex = 0;
  String _searchQuery = '';
  _OrderSort _sort = _OrderSort.newest;

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  List<CustomerOrder> get _filteredOrders {
    var list = List<CustomerOrder>.from(OrdersMockData.orders);
    final tab = _tabs[_selectedTabIndex];

    if (tab.status != null) {
      list = list.where((o) => o.status == tab.status).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list
          .where(
            (o) =>
                o.orderNumber.toLowerCase().contains(q) ||
                o.supplierName.toLowerCase().contains(q),
          )
          .toList();
    }

    list.sort((a, b) {
      switch (_sort) {
        case _OrderSort.newest:
          return b.placedAt.compareTo(a.placedAt);
        case _OrderSort.oldest:
          return a.placedAt.compareTo(b.placedAt);
        case _OrderSort.amountHigh:
          return b.total.compareTo(a.total);
        case _OrderSort.amountLow:
          return a.total.compareTo(b.total);
      }
    });

    return list;
  }

  void _onSearchChanged(String value) {
    setState(() => _searchQuery = value.trim());
  }

  void _focusSearch() {
    _searchFocusNode.requestFocus();
  }

  Future<void> _showFilterSheet() async {
    final result = await showModalBottomSheet<_OrderSort>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _OrderFilterSheet(current: _sort),
    );
    if (result != null) setState(() => _sort = result);
  }

  void _trackOrder(CustomerOrder order) {
    context.push('/order-tracking', extra: order.placedOrder);
  }

  void _viewDetails(CustomerOrder order) {
    context.push('/orders/${order.id}');
  }

  void _chatSupplier(CustomerOrder order) {
    context.push('/supplier/${order.supplierId}/chat');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);
    final orders = _filteredOrders;
    final hasAnyOrders = OrdersMockData.orders.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    8,
                    horizontalPadding,
                    0,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'My Orders',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: _focusSearch,
                        tooltip: 'Search orders',
                        icon: const Icon(
                          Icons.search_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                      IconButton(
                        onPressed: _showFilterSheet,
                        tooltip: 'Filter orders',
                        icon: const Icon(
                          Icons.tune_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    8,
                    horizontalPadding,
                    12,
                  ),
                  child: HomeSearchBar(
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    hint: 'Search orders by number or supplier...',
                    onChanged: _onSearchChanged,
                  ),
                ),
                _OrderStatusTabs(
                  tabs: _tabs,
                  selectedIndex: _selectedTabIndex,
                  onSelected: (index) =>
                      setState(() => _selectedTabIndex = index),
                ),
                Expanded(
                  child: !hasAnyOrders
                      ? const _OrdersEmptyState()
                      : orders.isEmpty
                          ? _OrdersNoResultsState(
                              tabLabel: _tabs[_selectedTabIndex].label,
                              hasSearch: _searchQuery.isNotEmpty,
                            )
                          : ListView.separated(
                              padding: EdgeInsets.fromLTRB(
                                horizontalPadding,
                                8,
                                horizontalPadding,
                                24,
                              ),
                              itemCount: orders.length,
                              separatorBuilder: (_, index) =>
                                  const SizedBox(height: 14),
                              itemBuilder: (context, index) {
                                final order = orders[index];
                                return OrderCard(
                                  order: order,
                                  animationDelay:
                                      Duration(milliseconds: 50 * index),
                                  onTrack: () => _trackOrder(order),
                                  onViewDetails: () => _viewDetails(order),
                                  onChatSupplier: () => _chatSupplier(order),
                                );
                              },
                            ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderTab {
  const _OrderTab({required this.label, required this.status});

  final String label;
  final CustomerOrderStatus? status;
}

enum _OrderSort { newest, oldest, amountHigh, amountLow }

class _OrderStatusTabs extends StatelessWidget {
  const _OrderStatusTabs({
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<_OrderTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: tabs.length,
        separatorBuilder: (_, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final tab = tabs[index];
          final isSelected = index == selectedIndex;

          return FilterChip(
            label: Text(tab.label),
            selected: isSelected,
            onSelected: (_) => onSelected(index),
            showCheckmark: false,
            labelStyle: TextStyle(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.text,
              fontSize: 13,
            ),
            selectedColor: AppColors.primary,
            backgroundColor: Colors.white,
            side: BorderSide(
              color: isSelected ? AppColors.primary : AppColors.border,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          );
        },
      ),
    );
  }
}

class _OrdersEmptyState extends StatelessWidget {
  const _OrdersEmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.receipt_long_outlined,
                size: 56,
                color: AppColors.primary.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No Orders Yet',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'When you place an order for building materials, it will appear here for easy tracking.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textMuted,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => context.go('/home'),
              icon: const Icon(Icons.storefront_rounded, size: 20),
              label: const Text('Browse Materials'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.secondary,
                minimumSize: const Size(0, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrdersNoResultsState extends StatelessWidget {
  const _OrdersNoResultsState({
    required this.tabLabel,
    required this.hasSearch,
  });

  final String tabLabel;
  final bool hasSearch;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 48,
              color: AppColors.textMuted.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 16),
            Text(
              hasSearch ? 'No matching orders' : 'No $tabLabel orders',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              hasSearch
                  ? 'Try a different order number or supplier name.'
                  : 'Orders with this status will show up here.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMuted,
                    height: 1.45,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderFilterSheet extends StatelessWidget {
  const _OrderFilterSheet({required this.current});

  final _OrderSort current;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Sort Orders',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 12),
            ..._OrderSort.values.map(
              (sort) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  _sortIcon(sort),
                  color: current == sort
                      ? AppColors.secondary
                      : AppColors.textMuted,
                ),
                title: Text(_sortLabel(sort)),
                trailing: current == sort
                    ? const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.secondary,
                      )
                    : null,
                onTap: () => Navigator.pop(context, sort),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static IconData _sortIcon(_OrderSort sort) {
    switch (sort) {
      case _OrderSort.newest:
        return Icons.arrow_downward_rounded;
      case _OrderSort.oldest:
        return Icons.arrow_upward_rounded;
      case _OrderSort.amountHigh:
        return Icons.trending_up_rounded;
      case _OrderSort.amountLow:
        return Icons.trending_down_rounded;
    }
  }

  static String _sortLabel(_OrderSort sort) {
    switch (sort) {
      case _OrderSort.newest:
        return 'Newest first';
      case _OrderSort.oldest:
        return 'Oldest first';
      case _OrderSort.amountHigh:
        return 'Amount: high to low';
      case _OrderSort.amountLow:
        return 'Amount: low to high';
    }
  }
}
