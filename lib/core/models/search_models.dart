import 'package:flutter/material.dart';

import 'category_item.dart';
import 'product.dart';
import 'shop.dart';

enum SearchTab { products, shops, categories }

extension SearchTabX on SearchTab {
  String get label {
    switch (this) {
      case SearchTab.products:
        return 'Products';
      case SearchTab.shops:
        return 'Shops';
      case SearchTab.categories:
        return 'Categories';
    }
  }
}

enum SearchSort { relevance, nearest, cheapest }

extension SearchSortX on SearchSort {
  String get label {
    switch (this) {
      case SearchSort.relevance:
        return 'Relevance';
      case SearchSort.nearest:
        return 'Nearest';
      case SearchSort.cheapest:
        return 'Cheapest';
    }
  }
}

class SearchFilters {
  const SearchFilters({
    this.maxDistanceKm,
    this.minRating,
    this.minPrice,
    this.maxPrice,
  });

  final double? maxDistanceKm;
  final double? minRating;
  final double? minPrice;
  final double? maxPrice;

  static const none = SearchFilters();

  bool get hasActiveFilters =>
      maxDistanceKm != null ||
      minRating != null ||
      minPrice != null ||
      maxPrice != null;

  int get activeCount {
    var count = 0;
    if (maxDistanceKm != null) count++;
    if (minRating != null) count++;
    if (minPrice != null) count++;
    if (maxPrice != null) count++;
    return count;
  }

  SearchFilters copyWith({
    double? maxDistanceKm,
    double? minRating,
    double? minPrice,
    double? maxPrice,
    bool clearMaxDistance = false,
    bool clearMinRating = false,
    bool clearMinPrice = false,
    bool clearMaxPrice = false,
  }) {
    return SearchFilters(
      maxDistanceKm:
          clearMaxDistance ? null : (maxDistanceKm ?? this.maxDistanceKm),
      minRating: clearMinRating ? null : (minRating ?? this.minRating),
      minPrice: clearMinPrice ? null : (minPrice ?? this.minPrice),
      maxPrice: clearMaxPrice ? null : (maxPrice ?? this.maxPrice),
    );
  }
}

class ProductSearchHit {
  const ProductSearchHit({
    required this.supplierId,
    required this.product,
    required this.supplierName,
    required this.distanceKm,
    required this.rating,
  });

  final String supplierId;
  final Product product;
  final String supplierName;
  final double distanceKm;
  final double rating;
}

class SearchSuggestion {
  const SearchSuggestion({
    required this.label,
    required this.tab,
    this.subtitle,
    this.icon = Icons.search_rounded,
  });

  final String label;
  final SearchTab tab;
  final String? subtitle;
  final IconData icon;
}

class SearchResults {
  const SearchResults({
    required this.products,
    required this.shops,
    required this.categories,
  });

  final List<ProductSearchHit> products;
  final List<Shop> shops;
  final List<CategoryItem> categories;

  static const empty = SearchResults(
    products: [],
    shops: [],
    categories: [],
  );

  bool get isEmpty =>
      products.isEmpty && shops.isEmpty && categories.isEmpty;

  int countFor(SearchTab tab) {
    switch (tab) {
      case SearchTab.products:
        return products.length;
      case SearchTab.shops:
        return shops.length;
      case SearchTab.categories:
        return categories.length;
    }
  }
}
