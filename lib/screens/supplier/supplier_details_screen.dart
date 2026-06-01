import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/supplier_mock_data.dart';
import '../../core/models/product.dart';
import '../../core/models/supplier.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/contact_action_bar.dart';
import '../../core/widgets/product_preview_list.dart';
import '../../core/widgets/reviews_section.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/supplier_profile_header.dart';

class SupplierDetailsScreen extends StatelessWidget {
  const SupplierDetailsScreen({super.key, required this.supplierId});

  final String supplierId;

  @override
  Widget build(BuildContext context) {
    final supplier = SupplierMockData.getSupplier(supplierId);

    if (supplier == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Supplier')),
        body: Center(
          child: Text(
            'Supplier not found',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      );
    }

    final products = SupplierMockData.getProducts(supplierId);
    final reviews = SupplierMockData.getReviews(supplierId);
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);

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
          supplier.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  8,
                  horizontalPadding,
                  100,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    SupplierProfileHeader(supplier: supplier),
                    const SizedBox(height: 24),
                    SectionHeader(
                      title: 'Products',
                      actionLabel: 'View all',
                      onActionTap: () => _openProductListing(context, supplier),
                    ),
                    const SizedBox(height: 12),
                    ProductPreviewList(
                      products: products,
                      onProductTap: (product) =>
                          _openProductDetails(context, supplier.id, product),
                    ),
                    const SizedBox(height: 24),
                    SectionHeader(
                      title: 'Reviews',
                      actionLabel: '${supplier.reviewCount} total',
                    ),
                    const SizedBox(height: 12),
                    ReviewsSection(reviews: reviews),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: ContactActionBar(
        onCall: () => _showContactSnack(context, supplier, isCall: true),
        onChat: () => context.push('/supplier/${supplier.id}/chat'),
      ),
    );
  }

  void _openProductListing(BuildContext context, Supplier supplier) {
    context.push('/supplier/${supplier.id}/products');
  }

  void _openProductDetails(
    BuildContext context,
    String supplierId,
    Product product,
  ) {
    context.push('/supplier/$supplierId/products/${product.id}');
  }

  void _showContactSnack(
    BuildContext context,
    Supplier supplier, {
    required bool isCall,
  }) {
    final action = isCall ? 'Calling' : 'Opening chat with';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text('$action ${supplier.name} (${supplier.phone})'),
      ),
    );
  }
}
