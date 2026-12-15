import 'package:flutter/material.dart';

/// A consistent pastel icon tile for category shortcuts.
class CategoryIcon extends StatelessWidget {
  const CategoryIcon({
    required this.icon,
    required this.color,
    this.imageAsset,
    this.size = 50,
    this.cornerRadius = 16,
    super.key,
  });

  final IconData icon;
  final Color color;
  final String? imageAsset;
  final double size;
  final double cornerRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(cornerRadius),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: imageAsset == null
          ? Icon(icon, color: color, size: size * 0.52)
          : Padding(
              padding: EdgeInsets.all(size * 0.16),
              child: Image.asset(
                imageAsset!,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(icon, color: color, size: size * 0.52),
              ),
            ),
    );
  }
}
