import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class OrderSupportActions extends StatelessWidget {
  const OrderSupportActions({
    super.key,
    required this.onCallSupport,
    required this.onMessageSupport,
  });

  final VoidCallback onCallSupport;
  final VoidCallback onMessageSupport;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onCallSupport,
            icon: const Icon(Icons.call_rounded, size: 20),
            label: const Text('Call Support'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: BorderSide(
                color: AppColors.primary.withValues(alpha: 0.25),
              ),
              minimumSize: const Size(0, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton.icon(
            onPressed: onMessageSupport,
            icon: const Icon(Icons.chat_bubble_rounded, size: 20),
            label: const Text('Message Support'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.secondary,
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
