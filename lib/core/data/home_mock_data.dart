import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/category_item.dart';
import '../models/shop.dart';
import 'categories_mock_data.dart';

class HomeMockData {
  static const locations = [
    'Koramangala, Bengaluru',
    'Indiranagar, Bengaluru',
    'Whitefield, Bengaluru',
    'HSR Layout, Bengaluru',
  ];

  static List<CategoryItem> get categories =>
      CategoriesMockData.all.take(8).toList(growable: false);

  static const featuredShops = [
    Shop(
      id: 'f1',
      name: 'BuildRight Mega Store',
      category: 'All Materials',
      rating: 4.8,
      distanceKm: 1.2,
      icon: Icons.store_mall_directory_rounded,
      color: AppColors.primary,
    ),
    Shop(
      id: 'f2',
      name: 'Nirman Supplies Hub',
      category: 'Cement & Steel',
      rating: 4.6,
      distanceKm: 2.4,
      icon: Icons.warehouse_outlined,
      color: Color(0xFF0369A1),
    ),
    Shop(
      id: 'f3',
      name: 'ProBuild Hardware',
      category: 'Tools & Fixtures',
      rating: 4.7,
      distanceKm: 0.8,
      icon: Icons.home_repair_service_outlined,
      color: Color(0xFF7C2D12),
    ),
  ];

  static const nearbyShops = [
    Shop(
      id: 'n1',
      name: 'City Cement Depot',
      category: 'Cement',
      rating: 4.5,
      distanceKm: 0.5,
      icon: Icons.local_shipping_outlined,
      color: Color(0xFF334155),
    ),
    Shop(
      id: 'n2',
      name: 'Steel World',
      category: 'Steel',
      rating: 4.3,
      distanceKm: 0.9,
      icon: Icons.precision_manufacturing_outlined,
      color: Color(0xFF1E293B),
    ),
    Shop(
      id: 'n3',
      name: 'Tile Palace',
      category: 'Tiles',
      rating: 4.4,
      distanceKm: 1.1,
      icon: Icons.view_module_outlined,
      color: Color(0xFF0284C7),
    ),
    Shop(
      id: 'n4',
      name: 'Rainbow Paints',
      category: 'Paint',
      rating: 4.2,
      distanceKm: 1.6,
      icon: Icons.palette_outlined,
      color: Color(0xFF9333EA),
      isOpen: false,
    ),
    Shop(
      id: 'n5',
      name: 'Aqua Flow Plumbing',
      category: 'Plumbing',
      rating: 4.6,
      distanceKm: 2.0,
      icon: Icons.water_drop_outlined,
      color: Color(0xFF0891B2),
    ),
  ];
}
