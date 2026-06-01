import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/supplier_mock_data.dart';
import '../../core/models/product.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/product_preview_list.dart';

typedef _WishlistEntry = ({String supplierId, Product product});

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  static const _wishlistItems = [
    ('f1', 'f1-p1'),
    ('f1', 'f1-p3'),
    ('n1', 'n1-p1'),
    ('f3', 'f3-p1'),
  ];

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);

    final products = <_WishlistEntry>[];
    for (final item in _wishlistItems) {
      final product = SupplierMockData.getProduct(item.$1, item.$2);
      if (product != null) {
        products.add((supplierId: item.$1, product: product));
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Wishlist',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: products.isEmpty
              ? _EmptyWishlist()
              : GridView.builder(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    8,
                    horizontalPadding,
                    24,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.68,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final entry = products[index];
                    return ProductPreviewCard(
                      product: entry.product,
                      width: double.infinity,
                      onTap: () => context.push(
                        '/supplier/${entry.supplierId}/products/${entry.product.id}',
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

class _EmptyWishlist extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 56,
              color: AppColors.primary.withValues(alpha: 0.35),
            ),
            const SizedBox(height: 16),
            Text(
              'Your wishlist is empty',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Save products you like to order them quickly later.',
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
