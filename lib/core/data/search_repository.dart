import 'package:flutter/material.dart';

import '../models/category_item.dart';
import '../models/product.dart';
import '../models/search_models.dart';
import '../models/shop.dart';
import '../models/supplier.dart';
import 'categories_mock_data.dart';
import 'home_mock_data.dart';
import 'supplier_mock_data.dart';

class SearchRepository {
  static const popularSearches = [
    'Cement',
    'TMT Steel',
    'Tiles',
    'Plumbing',
    'Paint',
    'River sand',
    'Bricks',
    'Electrical wire',
    'Roofing sheet',
    'Hardware tools',
  ];

  List<ProductSearchHit>? _productIndex;
  List<Shop>? _shopIndex;

  List<ProductSearchHit> get _products {
    _productIndex ??= _buildProductIndex();
    return _productIndex!;
  }

  List<Shop> get _shops {
    _shopIndex ??= _buildShopIndex();
    return _shopIndex!;
  }

  List<CategoryItem> get _categories => CategoriesMockData.all;

  List<ProductSearchHit> _buildProductIndex() {
    final hits = <ProductSearchHit>[];
    final seen = <String>{};

    void addHit(String supplierId, Product product) {
      final key = '$supplierId:${product.id}';
      if (seen.contains(key)) return;
      seen.add(key);

      final supplier = SupplierMockData.getSupplier(supplierId);
      hits.add(
        ProductSearchHit(
          supplierId: supplierId,
          product: product,
          supplierName: supplier?.name ?? 'Supplier',
          distanceKm: supplier?.distanceKm ?? 5,
          rating: supplier?.rating ?? 4,
        ),
      );
    }

    for (final entry in SupplierMockData.catalogEntries()) {
      addHit(entry.supplierId, entry.product);
    }

    for (final supplierId in ['f1', 'f2', 'f3', 'n1', 'n2', 'n3', 'n4', 'n5']) {
      for (final product in SupplierMockData.getProducts(supplierId)) {
        addHit(supplierId, product);
      }
    }

    return hits;
  }

  List<Shop> _buildShopIndex() {
    final map = <String, Shop>{};

    void addShop(Shop shop) => map[shop.id] = shop;

    for (final shop in HomeMockData.featuredShops) {
      addShop(shop);
    }
    for (final shop in HomeMockData.nearbyShops) {
      addShop(shop);
    }

    for (final supplier in _allSuppliers()) {
      addShop(_shopFromSupplier(supplier));
    }

    return map.values.toList();
  }

  List<Supplier> _allSuppliers() {
    const ids = ['f1', 'f2', 'f3', 'n1', 'n2', 'n3', 'n4', 'n5'];
    return ids.map(SupplierMockData.getSupplier).whereType<Supplier>().toList();
  }

  Shop _shopFromSupplier(Supplier supplier) {
    return Shop(
      id: supplier.id,
      name: supplier.name,
      category: supplier.category,
      rating: supplier.rating,
      distanceKm: supplier.distanceKm,
      icon: supplier.icon,
      color: supplier.color,
      isOpen: supplier.isOpen,
    );
  }

  List<SearchSuggestion> getSuggestions(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];

    final suggestions = <SearchSuggestion>[];
    final seen = <String>{};

    void add(String label, SearchTab tab, {String? subtitle, IconData? icon}) {
      final key = '$tab:$label';
      if (seen.contains(key)) return;
      if (!label.toLowerCase().contains(q)) return;
      seen.add(key);
      suggestions.add(
        SearchSuggestion(
          label: label,
          tab: tab,
          subtitle: subtitle,
          icon: icon ?? Icons.search_rounded,
        ),
      );
    }

    for (final term in popularSearches) {
      if (term.toLowerCase().contains(q)) {
        add(term, SearchTab.products, icon: Icons.trending_up_rounded);
      }
    }

    for (final hit in _products) {
      if (suggestions.length >= 12) break;
      add(
        hit.product.name,
        SearchTab.products,
        subtitle: hit.supplierName,
        icon: hit.product.icon,
      );
    }

    for (final shop in _shops) {
      if (suggestions.length >= 14) break;
      add(shop.name, SearchTab.shops, subtitle: shop.category, icon: shop.icon);
    }

    for (final category in _categories) {
      if (suggestions.length >= 16) break;
      add(
        category.name,
        SearchTab.categories,
        subtitle: '${category.productCount} products',
        icon: category.icon,
      );
    }

    return suggestions.take(8).toList();
  }

  Future<SearchResults> search({
    required String query,
    required SearchFilters filters,
    required SearchSort sort,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));

    final q = query.trim().toLowerCase();
    if (q.isEmpty) return SearchResults.empty;

    var products = _products.where((hit) {
      final text =
          '${hit.product.name} ${hit.product.category} ${hit.supplierName}'
              .toLowerCase();
      return text.contains(q);
    }).toList();

    var shops = _shops.where((shop) {
      final text = '${shop.name} ${shop.category}'.toLowerCase();
      return text.contains(q);
    }).toList();

    var categories = _categories.where((cat) {
      return cat.name.toLowerCase().contains(q);
    }).toList();

    products = _applyProductFilters(products, filters);
    shops = _applyShopFilters(shops, filters);
    categories = categories;

    products = _sortProducts(products, sort);
    shops = _sortShops(shops, sort);

    return SearchResults(
      products: products,
      shops: shops,
      categories: categories,
    );
  }

  List<ProductSearchHit> _applyProductFilters(
    List<ProductSearchHit> hits,
    SearchFilters filters,
  ) {
    return hits.where((hit) {
      if (filters.maxDistanceKm != null &&
          hit.distanceKm > filters.maxDistanceKm!) {
        return false;
      }
      if (filters.minRating != null && hit.rating < filters.minRating!) {
        return false;
      }
      if (filters.minPrice != null && hit.product.price < filters.minPrice!) {
        return false;
      }
      if (filters.maxPrice != null && hit.product.price > filters.maxPrice!) {
        return false;
      }
      return true;
    }).toList();
  }

  List<Shop> _applyShopFilters(List<Shop> shops, SearchFilters filters) {
    return shops.where((shop) {
      if (filters.maxDistanceKm != null &&
          shop.distanceKm > filters.maxDistanceKm!) {
        return false;
      }
      if (filters.minRating != null && shop.rating < filters.minRating!) {
        return false;
      }
      return true;
    }).toList();
  }

  List<ProductSearchHit> _sortProducts(
    List<ProductSearchHit> hits,
    SearchSort sort,
  ) {
    final sorted = List<ProductSearchHit>.from(hits);
    switch (sort) {
      case SearchSort.nearest:
        sorted.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
      case SearchSort.cheapest:
        sorted.sort((a, b) => a.product.price.compareTo(b.product.price));
      case SearchSort.relevance:
        break;
    }
    return sorted;
  }

  List<Shop> _sortShops(List<Shop> shops, SearchSort sort) {
    final sorted = List<Shop>.from(shops);
    switch (sort) {
      case SearchSort.nearest:
        sorted.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
      case SearchSort.cheapest:
        sorted.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
      case SearchSort.relevance:
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return sorted;
  }
}
