import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/product.dart';

class ProductPreviewCard extends StatelessWidget {
  const ProductPreviewCard({
    super.key,
    required this.product,
    this.onTap,
    this.width = 148,
  });

  final Product product;
  final VoidCallback? onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: width,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 64,
                  decoration: BoxDecoration(
                    color: product.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(product.icon, color: product.color, size: 28),
                ),
                const SizedBox(height: 8),
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '₹${product.price.toStringAsFixed(0)} / ${product.unit}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  product.inStock ? 'In stock' : 'Out of stock',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: product.inStock
                        ? const Color(0xFF15803D)
                        : AppColors.text.withValues(alpha: 0.5),
                    fontWeight: FontWeight.w600,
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

class ProductPreviewList extends StatelessWidget {
  const ProductPreviewList({
    super.key,
    required this.products,
    this.onProductTap,
    this.onViewAll,
  });

  final List<Product> products;
  final ValueChanged<Product>? onProductTap;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    final previewProducts = products.take(6).toList();
    final size = MediaQuery.sizeOf(context);
    final cardWidth = (size.width * 0.38).clamp(136.0, 160.0);

    return SizedBox(
      height: 176,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: previewProducts.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final product = previewProducts[index];
          return ProductPreviewCard(
            product: product,
            width: cardWidth,
            onTap: () => onProductTap?.call(product),
          );
        },
      ),
    );
  }
}
