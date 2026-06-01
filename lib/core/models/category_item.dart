import 'package:flutter/material.dart';

class CategoryItem {
  const CategoryItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.productCount,
    this.imageColor,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final int productCount;
  final Color? imageColor;

  Color get displayColor => imageColor ?? color;
}
