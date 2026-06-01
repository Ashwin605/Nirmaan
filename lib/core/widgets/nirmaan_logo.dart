import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class NirmaanLogo extends StatelessWidget {
  const NirmaanLogo({
    super.key,
    this.size = 72,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    final iconSize = size * 0.46;
    final radius = size * 0.22;

    return Semantics(
      label: 'Nirmaan logo',
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.22),
              blurRadius: size * 0.18,
              offset: Offset(0, size * 0.06),
            ),
          ],
        ),
        child: Icon(
          Icons.foundation_rounded,
          size: iconSize,
          color: Colors.white,
        ),
      ),
    );
  }
}
