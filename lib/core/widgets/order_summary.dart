import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({
    super.key,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.itemCount,
  });

  final double subtotal;
  final double deliveryFee;
  final double total;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Order summary',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 14),
          _SummaryRow(
            label: 'Items ($itemCount)',
            value: '₹${subtotal.toStringAsFixed(0)}',
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Delivery',
            value: deliveryFee == 0
                ? 'Free'
                : '₹${deliveryFee.toStringAsFixed(0)}',
            valueColor: deliveryFee == 0 ? const Color(0xFF15803D) : null,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          _SummaryRow(
            label: 'Total',
            value: '₹${total.toStringAsFixed(0)}',
            isBold: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
      color: isBold ? AppColors.primary : AppColors.text.withValues(alpha: 0.7),
    );
    final valueStyle = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
      color: valueColor ?? (isBold ? AppColors.secondary : AppColors.text),
    );

    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(value, style: valueStyle),
      ],
    );
  }
}
