import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.category,
    required this.icon,
    required this.color,
    this.inStock = true,
  });

  final String id;
  final String name;
  final double price;
  final String unit;
  final String category;
  final IconData icon;
  final Color color;
  final bool inStock;
}
