import 'package:flutter/material.dart';

class CoffeeImage extends StatelessWidget {
  const CoffeeImage({
    required this.imageUrl,
    required this.borderRadius,
    super.key,
    this.width,
    this.height,
  });

  final String imageUrl;
  final BorderRadius borderRadius;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: width,
            height: height,
            color: const Color(0xFFEAD8C7),
            child: const Icon(Icons.local_cafe, color: Color(0xFF8B5E3C)),
          );
        },
      ),
    );
  }
}
