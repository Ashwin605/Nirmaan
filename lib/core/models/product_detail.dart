import 'package:flutter/material.dart';

import 'product.dart';

class ProductSpecification {
  const ProductSpecification({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;
}

class ProductImageSlide {
  const ProductImageSlide({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;
}

class ProductDetail {
  const ProductDetail({
    required this.product,
    required this.description,
    required this.specifications,
    required this.images,
  });

  final Product product;
  final String description;
  final List<ProductSpecification> specifications;
  final List<ProductImageSlide> images;

  factory ProductDetail.fromProduct(Product product) {
    return ProductDetail(
      product: product,
      description:
          'High-quality ${product.name.toLowerCase()} suitable for residential and commercial construction projects. Sourced from trusted brands with quality assurance.',
      specifications: _defaultSpecifications(product),
      images: _defaultImages(product),
    );
  }

  static List<ProductSpecification> _defaultSpecifications(Product product) {
    return [
      ProductSpecification(label: 'Category', value: product.category),
      ProductSpecification(label: 'Unit', value: product.unit),
      ProductSpecification(
        label: 'Availability',
        value: product.inStock ? 'In stock' : 'Out of stock',
      ),
      const ProductSpecification(label: 'Brand', value: 'Buildmart Verified'),
      const ProductSpecification(label: 'Delivery', value: 'Same-day available'),
      ProductSpecification(label: 'Min. order', value: '1 ${product.unit}'),
    ];
  }

  static List<ProductImageSlide> _defaultImages(Product product) {
    return [
      ProductImageSlide(
        icon: product.icon,
        color: product.color,
        label: 'Front view',
      ),
      ProductImageSlide(
        icon: Icons.zoom_in_map_outlined,
        color: product.color.withValues(alpha: 0.85),
        label: 'Packaging',
      ),
      ProductImageSlide(
        icon: Icons.verified_outlined,
        color: product.color.withValues(alpha: 0.7),
        label: 'Quality certified',
      ),
    ];
  }
}
