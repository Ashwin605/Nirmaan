import 'product.dart';

class CategoryCatalogEntry {
  const CategoryCatalogEntry({
    required this.supplierId,
    required this.product,
  });

  final String supplierId;
  final Product product;
}
