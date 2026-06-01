import 'package:flutter/material.dart';

class Shop {
  const Shop({
    required this.id,
    required this.name,
    required this.category,
    required this.rating,
    required this.distanceKm,
    required this.icon,
    required this.color,
    this.isOpen = true,
  });

  final String id;
  final String name;
  final String category;
  final double rating;
  final double distanceKm;
  final IconData icon;
  final Color color;
  final bool isOpen;
}
