import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/shop.dart';

class ShopCard extends StatelessWidget {
  const ShopCard({
    super.key,
    required this.shop,
    this.onTap,
    this.compact = false,
  });

  final Shop shop;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(compact ? 16 : 14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(compact ? 16 : 14),
        child: Padding(
          padding: EdgeInsets.all(compact ? 14 : 12),
          child: Row(
            children: [
              Container(
                width: compact ? 64 : 56,
                height: compact ? 64 : 56,
                decoration: BoxDecoration(
                  color: shop.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(shop.icon, color: shop.color, size: compact ? 30 : 26),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shop.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      shop.category,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.text.withValues(alpha: 0.6),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: Color(0xFFFBBF24),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          shop.rating.toStringAsFixed(1),
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Icon(
                          Icons.place_outlined,
                          size: 14,
                          color: AppColors.text.withValues(alpha: 0.45),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${shop.distanceKm.toStringAsFixed(1)} km',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.text.withValues(alpha: 0.55),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: shop.isOpen
                          ? const Color(0xFFDCFCE7)
                          : AppColors.text.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      shop.isOpen ? 'Open' : 'Closed',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: shop.isOpen
                            ? const Color(0xFF15803D)
                            : AppColors.text.withValues(alpha: 0.55),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (!compact) ...[
                    const SizedBox(height: 12),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.text.withValues(alpha: 0.35),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
