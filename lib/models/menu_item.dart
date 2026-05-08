import 'package:flutter/material.dart';

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.accentColor,
    this.isBestSeller = false,
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  final double rating;
  final String imageUrl;
  final Color accentColor;
  final bool isBestSeller;
}
