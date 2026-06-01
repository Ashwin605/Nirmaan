import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/supplier_mock_data.dart';
import '../../core/providers/cart_provider.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/product_image_carousel.dart';
import '../../core/widgets/quantity_selector.dart';
import '../../core/widgets/specifications_section.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({
    super.key,
    required this.supplierId,
    required this.productId,
  });

  final String supplierId;
  final String productId;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final detail = SupplierMockData.getProductDetail(
      widget.supplierId,
      widget.productId,
    );
    final supplier = SupplierMockData.getSupplier(widget.supplierId);
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);

    if (detail == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Product')),
        body: const Center(child: Text('Product not found')),
      );
    }

    final product = detail.product;
    final lineTotal = product.price * _quantity;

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
        title: Text(
          product.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, _) {
              if (cart.totalQuantity == 0) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Center(
                  child: InkWell(
                    onTap: () => context.push('/cart'),
                    borderRadius: BorderRadius.circular(99),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        '${cart.totalQuantity} in cart',
                        style:
                            Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: AppColors.secondary,
                                  fontWeight: FontWeight.w700,
                                ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              8,
              horizontalPadding,
              120,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProductImageCarousel(images: detail.images),
                const SizedBox(height: 20),
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                ),
                const SizedBox(height: 6),
                if (supplier != null)
                  Text(
                    'Sold by ${supplier.name}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.text.withValues(alpha: 0.65),
                        ),
                  ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      '₹${product.price.toStringAsFixed(0)}',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.secondary,
                          ),
                    ),
                    Text(
                      ' / ${product.unit}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.text.withValues(alpha: 0.6),
                          ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: product.inStock
                            ? const Color(0xFFDCFCE7)
                            : AppColors.text.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        product.inStock ? 'In stock' : 'Out of stock',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: product.inStock
                                  ? const Color(0xFF15803D)
                                  : AppColors.text.withValues(alpha: 0.55),
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Text(
                      'Quantity',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                    ),
                    const Spacer(),
                    QuantitySelector(
                      quantity: _quantity,
                      enabled: product.inStock,
                      onChanged: (value) => setState(() => _quantity = value),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Description',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  detail.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.text.withValues(alpha: 0.75),
                        height: 1.5,
                      ),
                ),
                const SizedBox(height: 20),
                SpecificationsSection(specifications: detail.specifications),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _AddToCartBar(
        lineTotal: lineTotal,
        enabled: product.inStock,
        onAddToCart: () => _addToCart(context, product.id),
      ),
    );
  }

  void _addToCart(BuildContext context, String productId) {
    final detail = SupplierMockData.getProductDetail(
      widget.supplierId,
      productId,
    );
    if (detail == null || !detail.product.inStock) return;

    context.read<CartProvider>().addToCart(
          product: detail.product,
          supplierId: widget.supplierId,
          quantity: _quantity,
        );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text(
          'Added $_quantity × ${detail.product.name} to cart',
        ),
      ),
    );
  }
}

class _AddToCartBar extends StatelessWidget {
  const _AddToCartBar({
    required this.lineTotal,
    required this.enabled,
    required this.onAddToCart,
  });

  final double lineTotal;
  final bool enabled;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.text.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Total',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.text.withValues(alpha: 0.6),
                        ),
                  ),
                  Text(
                    '₹${lineTotal.toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: CustomButton(
                label: enabled ? 'Add to cart' : 'Out of stock',
                icon: Icons.shopping_cart_outlined,
                onPressed: enabled ? onAddToCart : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
