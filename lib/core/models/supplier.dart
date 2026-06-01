import 'package:flutter/material.dart';

class Supplier {
  const Supplier({
    required this.id,
    required this.name,
    required this.category,
    required this.rating,
    required this.distanceKm,
    required this.icon,
    required this.color,
    required this.phone,
    required this.address,
    required this.description,
    required this.openHours,
    required this.reviewCount,
    this.isOpen = true,
  });

  final String id;
  final String name;
  final String category;
  final double rating;
  final double distanceKm;
  final IconData icon;
  final Color color;
  final String phone;
  final String address;
  final String description;
  final String openHours;
  final int reviewCount;
  final bool isOpen;
}
