import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/category_catalog_entry.dart';
import '../models/product.dart';
import '../models/product_detail.dart';
import '../models/review.dart';
import '../models/supplier.dart';

class SupplierMockData {
  static const _suppliers = {
    'f1': Supplier(
      id: 'f1',
      name: 'BuildRight Mega Store',
      category: 'All Materials',
      rating: 4.8,
      distanceKm: 1.2,
      icon: Icons.store_mall_directory_rounded,
      color: AppColors.primary,
      phone: '+91 98765 43210',
      address: '12, Industrial Layout, Koramangala, Bengaluru',
      description:
          'One-stop shop for cement, steel, tiles, and hardware with same-day delivery across South Bengaluru.',
      openHours: 'Mon–Sat · 8:00 AM – 9:00 PM',
      reviewCount: 248,
    ),
    'f2': Supplier(
      id: 'f2',
      name: 'Nirman Supplies Hub',
      category: 'Cement & Steel',
      rating: 4.6,
      distanceKm: 2.4,
      icon: Icons.warehouse_outlined,
      color: Color(0xFF0369A1),
      phone: '+91 91234 56780',
      address: '45, Warehouse Road, Whitefield, Bengaluru',
      description:
          'Wholesale cement and TMT steel supplier trusted by contractors for bulk orders and competitive pricing.',
      openHours: 'Mon–Sun · 7:00 AM – 8:00 PM',
      reviewCount: 186,
    ),
    'f3': Supplier(
      id: 'f3',
      name: 'ProBuild Hardware',
      category: 'Tools & Fixtures',
      rating: 4.7,
      distanceKm: 0.8,
      icon: Icons.home_repair_service_outlined,
      color: Color(0xFF7C2D12),
      phone: '+91 99887 76655',
      address: '8, 5th Block, HSR Layout, Bengaluru',
      description:
          'Premium tools, plumbing fixtures, and electrical fittings for residential and commercial projects.',
      openHours: 'Mon–Sat · 9:00 AM – 8:30 PM',
      reviewCount: 132,
    ),
    'n1': Supplier(
      id: 'n1',
      name: 'City Cement Depot',
      category: 'Cement',
      rating: 4.5,
      distanceKm: 0.5,
      icon: Icons.local_shipping_outlined,
      color: Color(0xFF334155),
      phone: '+91 90123 45678',
      address: '3, Ring Road, Koramangala, Bengaluru',
      description:
          'Authorized dealer for leading cement brands with quick loading and doorstep delivery.',
      openHours: 'Mon–Sat · 6:30 AM – 7:30 PM',
      reviewCount: 94,
    ),
    'n2': Supplier(
      id: 'n2',
      name: 'Steel World',
      category: 'Steel',
      rating: 4.3,
      distanceKm: 0.9,
      icon: Icons.precision_manufacturing_outlined,
      color: Color(0xFF1E293B),
      phone: '+91 93456 78901',
      address: '22, Peenya Industrial Area, Bengaluru',
      description:
          'Structural steel, TMT bars, and MS angles with cut-to-size service and bulk discounts.',
      openHours: 'Mon–Sat · 8:00 AM – 7:00 PM',
      reviewCount: 71,
    ),
    'n3': Supplier(
      id: 'n3',
      name: 'Tile Palace',
      category: 'Tiles',
      rating: 4.4,
      distanceKm: 1.1,
      icon: Icons.view_module_outlined,
      color: Color(0xFF0284C7),
      phone: '+91 87654 32109',
      address: '19, Commercial Street, Indiranagar, Bengaluru',
      description:
          'Floor and wall tiles from top brands with in-store design consultation and sample kits.',
      openHours: 'Mon–Sun · 10:00 AM – 8:00 PM',
      reviewCount: 58,
    ),
    'n4': Supplier(
      id: 'n4',
      name: 'Rainbow Paints',
      category: 'Paint',
      rating: 4.2,
      distanceKm: 1.6,
      icon: Icons.palette_outlined,
      color: Color(0xFF9333EA),
      phone: '+91 88990 01122',
      address: '7, MG Road, Bengaluru',
      description:
          'Interior and exterior paints, primers, and waterproofing solutions with custom tinting.',
      openHours: 'Mon–Sat · 9:30 AM – 7:30 PM',
      reviewCount: 45,
      isOpen: false,
    ),
    'n5': Supplier(
      id: 'n5',
      name: 'Aqua Flow Plumbing',
      category: 'Plumbing',
      rating: 4.6,
      distanceKm: 2.0,
      icon: Icons.water_drop_outlined,
      color: Color(0xFF0891B2),
      phone: '+91 99001 22334',
      address: '14, BTM Layout 2nd Stage, Bengaluru',
      description:
          'Pipes, fittings, sanitaryware, and water pumps with expert guidance for project planning.',
      openHours: 'Mon–Sat · 8:30 AM – 8:00 PM',
      reviewCount: 63,
    ),
  };

  static Supplier? getSupplier(String id) => _suppliers[id];

  static List<Product> getProducts(String supplierId) {
    return _products[supplierId] ?? _defaultProducts;
  }

  static List<CategoryCatalogEntry> catalogEntries() {
    final entries = <CategoryCatalogEntry>[];
    for (final entry in _products.entries) {
      for (final product in entry.value) {
        entries.add(
          CategoryCatalogEntry(
            supplierId: entry.key,
            product: product,
          ),
        );
      }
    }
    return entries;
  }

  static List<Review> getReviews(String supplierId) {
    return _reviews[supplierId] ?? _defaultReviews;
  }

  static Product? getProduct(String supplierId, String productId) {
    for (final product in getProducts(supplierId)) {
      if (product.id == productId) return product;
    }
    return null;
  }

  static ProductDetail? getProductDetail(String supplierId, String productId) {
    final product = getProduct(supplierId, productId);
    if (product == null) return null;

    final key = '$supplierId:$productId';
    return _productDetails[key] ?? ProductDetail.fromProduct(product);
  }

  static const _productDetails = <String, ProductDetail>{
    'f1:f1-p1': ProductDetail(
      product: Product(
        id: 'f1-p1',
        name: 'UltraTech OPC 53',
        price: 410,
        unit: 'bag',
        category: 'Cement',
        icon: Icons.inventory_2_outlined,
        color: Color(0xFF64748B),
      ),
      description:
          'Premium OPC 53 grade cement with high compressive strength, ideal for structural concrete, RCC, and heavy-duty construction work.',
      specifications: [
        ProductSpecification(label: 'Grade', value: 'OPC 53'),
        ProductSpecification(label: 'Pack size', value: '50 kg bag'),
        ProductSpecification(label: 'Setting time', value: 'Initial 30 min'),
        ProductSpecification(label: 'Brand', value: 'UltraTech'),
        ProductSpecification(label: 'Usage', value: 'Structural concrete'),
        ProductSpecification(label: 'Delivery', value: 'Same-day in Bengaluru'),
      ],
      images: [
        ProductImageSlide(
          icon: Icons.inventory_2_outlined,
          color: Color(0xFF64748B),
          label: 'Front view',
        ),
        ProductImageSlide(
          icon: Icons.local_shipping_outlined,
          color: Color(0xFF475569),
          label: 'Bulk delivery',
        ),
        ProductImageSlide(
          icon: Icons.verified_outlined,
          color: Color(0xFF334155),
          label: 'ISI certified',
        ),
      ],
    ),
  };

  static const _defaultProducts = [
    Product(
      id: 'p1',
      name: 'OPC 53 Grade Cement',
      price: 395,
      unit: 'bag',
      category: 'Cement',
      icon: Icons.inventory_2_outlined,
      color: Color(0xFF64748B),
    ),
    Product(
      id: 'p2',
      name: 'TMT Steel 12mm',
      price: 68,
      unit: 'kg',
      category: 'Steel',
      icon: Icons.construction_outlined,
      color: Color(0xFF475569),
    ),
    Product(
      id: 'p3',
      name: 'Vitrified Floor Tile',
      price: 52,
      unit: 'sq.ft',
      category: 'Tiles',
      icon: Icons.grid_view_rounded,
      color: Color(0xFF0EA5E9),
    ),
    Product(
      id: 'p4',
      name: 'Exterior Emulsion',
      price: 285,
      unit: 'L',
      category: 'Paint',
      icon: Icons.format_paint_outlined,
      color: Color(0xFF8B5CF6),
    ),
    Product(
      id: 'p5',
      name: 'PVC Pipe 2 inch',
      price: 145,
      unit: 'piece',
      category: 'Plumbing',
      icon: Icons.plumbing_outlined,
      color: Color(0xFF06B6D4),
    ),
    Product(
      id: 'p6',
      name: 'Power Drill Kit',
      price: 2499,
      unit: 'set',
      category: 'Tools',
      icon: Icons.handyman_outlined,
      color: Color(0xFFEF4444),
      inStock: false,
    ),
  ];

  static const _defaultReviews = [
    Review(
      id: 'r1',
      author: 'Rahul Sharma',
      rating: 5,
      comment:
          'Excellent quality materials and fast delivery. The team helped me pick the right cement grade for my project.',
      timeAgo: '2 days ago',
    ),
    Review(
      id: 'r2',
      author: 'Priya Menon',
      rating: 4.5,
      comment:
          'Good pricing on bulk orders. Delivery was on time and packaging was neat.',
      timeAgo: '1 week ago',
    ),
    Review(
      id: 'r3',
      author: 'Arjun Patel',
      rating: 4,
      comment:
          'Wide product range and helpful staff. Would recommend for renovation supplies.',
      timeAgo: '2 weeks ago',
    ),
  ];

  static const _products = <String, List<Product>>{
    'f1': [
      Product(
        id: 'f1-p1',
        name: 'UltraTech OPC 53',
        price: 410,
        unit: 'bag',
        category: 'Cement',
        icon: Icons.inventory_2_outlined,
        color: Color(0xFF64748B),
      ),
      Product(
        id: 'f1-p2',
        name: 'JSW NeoSteel TMT',
        price: 72,
        unit: 'kg',
        category: 'Steel',
        icon: Icons.construction_outlined,
        color: Color(0xFF475569),
      ),
      Product(
        id: 'f1-p3',
        name: 'Kajaria Vitrified Tile',
        price: 58,
        unit: 'sq.ft',
        category: 'Tiles',
        icon: Icons.grid_view_rounded,
        color: Color(0xFF0EA5E9),
      ),
      Product(
        id: 'f1-p4',
        name: 'Asian Paints Apex',
        price: 310,
        unit: 'L',
        category: 'Paint',
        icon: Icons.format_paint_outlined,
        color: Color(0xFF8B5CF6),
      ),
      Product(
        id: 'f1-p5',
        name: 'Red Clay Bricks',
        price: 8,
        unit: 'piece',
        category: 'Bricks',
        icon: Icons.grid_4x4_rounded,
        color: Color(0xFFB45309),
      ),
      Product(
        id: 'f1-p6',
        name: 'Metal Roofing Sheet',
        price: 420,
        unit: 'sheet',
        category: 'Roofing',
        icon: Icons.roofing_rounded,
        color: Color(0xFF0369A1),
      ),
    ],
    'f2': [
      Product(
        id: 'f2-p1',
        name: 'Fly Ash Bricks',
        price: 11,
        unit: 'piece',
        category: 'Bricks',
        icon: Icons.grid_4x4_rounded,
        color: Color(0xFF92400E),
      ),
      Product(
        id: 'f2-p2',
        name: 'River Sand',
        price: 55,
        unit: 'cft',
        category: 'Sand & Aggregates',
        icon: Icons.terrain_rounded,
        color: Color(0xFFD97706),
      ),
      Product(
        id: 'f2-p3',
        name: 'UPVC Roofing Panel',
        price: 580,
        unit: 'sheet',
        category: 'Roofing',
        icon: Icons.house_siding_rounded,
        color: AppColors.primary,
      ),
    ],
    'f3': [
      Product(
        id: 'f3-p1',
        name: 'Copper Wire 2.5mm',
        price: 1850,
        unit: 'coil',
        category: 'Electrical',
        icon: Icons.cable_rounded,
        color: Color(0xFFF59E0B),
      ),
      Product(
        id: 'f3-p2',
        name: 'Modular Switch 6A',
        price: 120,
        unit: 'piece',
        category: 'Electrical',
        icon: Icons.electrical_services_rounded,
        color: Color(0xFFEAB308),
      ),
      Product(
        id: 'f3-p3',
        name: 'Stainless Hinges Set',
        price: 320,
        unit: 'set',
        category: 'Hardware',
        icon: Icons.handyman_rounded,
        color: Color(0xFFEF4444),
      ),
    ],
    'n1': [
      Product(
        id: 'n1-p1',
        name: 'ACC Gold Cement',
        price: 388,
        unit: 'bag',
        category: 'Cement',
        icon: Icons.inventory_2_outlined,
        color: Color(0xFF64748B),
      ),
      Product(
        id: 'n1-p2',
        name: 'Ambuja Plus Cement',
        price: 402,
        unit: 'bag',
        category: 'Cement',
        icon: Icons.inventory_2_outlined,
        color: Color(0xFF334155),
      ),
      Product(
        id: 'n1-p3',
        name: 'Ready Mix Plaster',
        price: 420,
        unit: 'bag',
        category: 'Cement',
        icon: Icons.home_work_outlined,
        color: Color(0xFF475569),
      ),
      Product(
        id: 'n1-p4',
        name: 'M-Sand',
        price: 48,
        unit: 'cft',
        category: 'Sand & Aggregates',
        icon: Icons.landscape_rounded,
        color: Color(0xFFCA8A04),
      ),
    ],
  };

  static const _reviews = <String, List<Review>>{
    'f1': [
      Review(
        id: 'f1-r1',
        author: 'Vikram Reddy',
        rating: 5,
        comment:
            'BuildRight is my go-to for every site. Reliable stock and honest pricing every time.',
        timeAgo: '3 days ago',
      ),
      Review(
        id: 'f1-r2',
        author: 'Sneha Iyer',
        rating: 4.5,
        comment:
            'Same-day delivery saved our pour schedule. Highly professional team.',
        timeAgo: '5 days ago',
      ),
      Review(
        id: 'f1-r3',
        author: 'Mohammed Ali',
        rating: 4.5,
        comment: 'Great variety under one roof. Billing and loading were smooth.',
        timeAgo: '1 week ago',
      ),
    ],
  };
}
