import 'package:flutter/material.dart';

import '../models/category_catalog_entry.dart';
import '../models/category_item.dart';
import 'supplier_mock_data.dart';

class CategoriesMockData {
  static const all = <CategoryItem>[
    CategoryItem(
      id: 'cement',
      name: 'Cement',
      icon: Icons.inventory_2_rounded,
      color: Color(0xFF64748B),
      productCount: 142,
    ),
    CategoryItem(
      id: 'steel-iron',
      name: 'Steel & Iron',
      icon: Icons.construction_rounded,
      color: Color(0xFF475569),
      productCount: 98,
    ),
    CategoryItem(
      id: 'bricks',
      name: 'Bricks',
      icon: Icons.grid_4x4_rounded,
      color: Color(0xFFB45309),
      productCount: 76,
    ),
    CategoryItem(
      id: 'sand-aggregates',
      name: 'Sand & Aggregates',
      icon: Icons.terrain_rounded,
      color: Color(0xFFD97706),
      productCount: 54,
    ),
    CategoryItem(
      id: 'plumbing',
      name: 'Plumbing',
      icon: Icons.plumbing_rounded,
      color: Color(0xFF06B6D4),
      productCount: 118,
    ),
    CategoryItem(
      id: 'electrical',
      name: 'Electrical',
      icon: Icons.electrical_services_rounded,
      color: Color(0xFFF59E0B),
      productCount: 165,
    ),
    CategoryItem(
      id: 'hardware',
      name: 'Hardware',
      icon: Icons.handyman_rounded,
      color: Color(0xFFEF4444),
      productCount: 203,
    ),
    CategoryItem(
      id: 'roofing',
      name: 'Roofing',
      icon: Icons.roofing_rounded,
      color: Color(0xFF0369A1),
      productCount: 47,
    ),
    CategoryItem(
      id: 'paints',
      name: 'Paints',
      icon: Icons.format_paint_rounded,
      color: Color(0xFF8B5CF6),
      productCount: 89,
    ),
    CategoryItem(
      id: 'tiles-flooring',
      name: 'Tiles & Flooring',
      icon: Icons.layers_rounded,
      color: Color(0xFF0EA5E9),
      productCount: 124,
    ),
  ];

  static const _productCategoryTags = <String, List<String>>{
    'cement': ['Cement'],
    'steel-iron': ['Steel'],
    'bricks': ['Bricks'],
    'sand-aggregates': ['Sand & Aggregates'],
    'plumbing': ['Plumbing'],
    'electrical': ['Electrical'],
    'hardware': ['Tools', 'Hardware', 'Tools & Fixtures'],
    'roofing': ['Roofing'],
    'paints': ['Paint'],
    'tiles-flooring': ['Tiles'],
  };

  static CategoryItem? getCategory(String id) {
    for (final category in all) {
      if (category.id == id) return category;
    }
    return null;
  }

  static List<CategoryCatalogEntry> getCatalogProducts(String categoryId) {
    final tags = _productCategoryTags[categoryId];
    if (tags == null) return const [];

    return SupplierMockData.catalogEntries()
        .where((entry) => tags.contains(entry.product.category))
        .toList(growable: false);
  }
}
