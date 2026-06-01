import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/supplier_mock_data.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/product_preview_list.dart';

class ProductListingScreen extends StatelessWidget {
  const ProductListingScreen({
    super.key,
    required this.supplierId,
  });

  final String supplierId;

  @override
  Widget build(BuildContext context) {
    final supplier = SupplierMockData.getSupplier(supplierId);
    final products = SupplierMockData.getProducts(supplierId);
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);
    final crossAxisCount = Responsive.isCompact(context) ? 2 : 3;

    if (supplier == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Products')),
        body: const Center(child: Text('Supplier not found')),
      );
    }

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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'All Products',
              style: TextStyle(
                color: AppColors.text,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            Text(
              supplier.name,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.text.withValues(alpha: 0.6),
                  ),
            ),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: products.isEmpty
              ? Center(
                  child: Text(
                    'No products available',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.text.withValues(alpha: 0.6),
                        ),
                  ),
                )
              : GridView.builder(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    8,
                    horizontalPadding,
                    24,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.68,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    return ProductPreviewCard(
                      product: products[index],
                      width: double.infinity,
                      onTap: () => context.push(
                        '/supplier/$supplierId/products/${products[index].id}',
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
