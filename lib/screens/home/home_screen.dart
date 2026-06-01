import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/home_mock_data.dart';
import '../../core/models/category_item.dart';
import '../../core/models/shop.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/category_grid.dart';
import '../../core/widgets/custom_bottom_nav.dart';
import '../../core/widgets/featured_shop_carousel.dart';
import '../../core/widgets/home_search_bar.dart';
import '../../core/widgets/location_selector.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/shop_card.dart';
import '../categories/categories_screen.dart';
import '../orders/orders_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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

  int _navIndex = 0;
  String _selectedLocation = HomeMockData.locations.first;

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _navIndex,
        children: [
          _HomeTab(
            location: _selectedLocation,
            onLocationChanged: (location) {
              setState(() => _selectedLocation = location);
            },
            onCategoryTap: (category) =>
                context.push('/category/${category.id}'),
            onShopTap: (shop) => context.push('/supplier/${shop.id}'),
          ),
          const CategoriesScreen(),
          const OrdersScreen(),
          ProfileScreen(
            onMyOrdersTap: () => setState(() => _navIndex = 2),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _navIndex,
        items: _navItems,
        onTap: (index) => setState(() => _navIndex = index),
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({
    required this.location,
    required this.onLocationChanged,
    required this.onCategoryTap,
    required this.onShopTap,
  });

  final String location;
  final ValueChanged<String> onLocationChanged;
  final ValueChanged<CategoryItem> onCategoryTap;
  final ValueChanged<Shop> onShopTap;

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);

    return SafeArea(
      bottom: false,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    16,
                    horizontalPadding,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: LocationSelector(
                              location: location,
                              locations: HomeMockData.locations,
                              onLocationChanged: onLocationChanged,
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () {},
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(
                              Icons.notifications_outlined,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Find building\nmaterials nearby',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primary,
                                  height: 1.2,
                                ),
                      ),
                      const SizedBox(height: 16),
                      HomeSearchBar(
                        readOnly: true,
                        onTap: () => context.push('/search'),
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'Categories'),
                      const SizedBox(height: 12),
                      CategoryGrid(
                        categories: HomeMockData.categories,
                        onCategoryTap: onCategoryTap,
                      ),
                      const SizedBox(height: 24),
                      SectionHeader(
                        title: 'Featured shops',
                        actionLabel: 'See all',
                        onActionTap: () {},
                      ),
                      const SizedBox(height: 12),
                      FeaturedShopCarousel(
                        shops: HomeMockData.featuredShops,
                        onShopTap: onShopTap,
                      ),
                      const SizedBox(height: 24),
                      SectionHeader(
                        title: 'Nearby shops',
                        actionLabel: 'View map',
                        onActionTap: () {},
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  0,
                  horizontalPadding,
                  24,
                ),
                sliver: SliverList.separated(
                  itemCount: HomeMockData.nearbyShops.length,
                  separatorBuilder: (_, index) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final shop = HomeMockData.nearbyShops[index];
                    return ShopCard(
                      shop: shop,
                      onTap: () => onShopTap(shop),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({
    required this.title,
    required this.icon,
    required this.message,
  });

  final String title;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 56, color: AppColors.secondary),
              const SizedBox(height: 16),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.text.withValues(alpha: 0.65),
                      height: 1.5,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
