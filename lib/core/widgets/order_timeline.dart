import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/order_tracking_status.dart';

String _formatTime(DateTime time) {
  final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final minute = time.minute.toString().padLeft(2, '0');
  final period = time.hour >= 12 ? 'PM' : 'AM';
  return '$hour:$minute $period';
}

class OrderTimeline extends StatelessWidget {
  const OrderTimeline({
    super.key,
    required this.steps,
  });

  final List<OrderTrackingStep> steps;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Delivery timeline',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
          ),
          const SizedBox(height: 16),
          ...List.generate(steps.length, (index) {
            final step = steps[index];
            final isLast = index == steps.length - 1;

            return _AnimatedTimelineEntry(
              key: ValueKey('${step.status}-${step.isActive}-${step.isCompleted}'),
              step: step,
              showConnector: !isLast,
              isNextCompleted: !isLast && steps[index + 1].isCompleted,
            );
          }),
        ],
      ),
    );
  }
}

class _AnimatedTimelineEntry extends StatelessWidget {
  const _AnimatedTimelineEntry({
    super.key,
    required this.step,
    required this.showConnector,
    required this.isNextCompleted,
  });

  final OrderTrackingStep step;
  final bool showConnector;
  final bool isNextCompleted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isFuture = !step.isCompleted && !step.isActive;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 350),
      opacity: isFuture ? 0.55 : 1,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                _TimelineDot(step: step),
                if (showConnector)
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOut,
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: isNextCompleted || step.isCompleted
                          ? AppColors.secondary
                          : AppColors.text.withValues(alpha: 0.12),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: showConnector ? 20 : 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 300),
                            style: theme.textTheme.titleSmall!.copyWith(
                              fontWeight: FontWeight.w700,
                              color: step.isActive
                                  ? AppColors.secondary
                                  : step.isCompleted
                                      ? AppColors.text
                                      : AppColors.text.withValues(alpha: 0.45),
                            ),
                            child: Text(step.title),
                          ),
                        ),
                        if (step.timestamp != null)
                          AnimatedOpacity(
                            duration: const Duration(milliseconds: 300),
                            opacity: step.isCompleted || step.isActive ? 1 : 0,
                            child: Text(
                              _formatTime(step.timestamp!),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: AppColors.text.withValues(alpha: 0.5),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      step.subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isFuture
                            ? AppColors.text.withValues(alpha: 0.45)
                            : AppColors.text.withValues(alpha: 0.65),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineDot extends StatelessWidget {
  const _TimelineDot({required this.step});

  final OrderTrackingStep step;

  @override
  Widget build(BuildContext context) {
    final isPending = !step.isCompleted && !step.isActive;

    if (step.isActive) {
      return _PulsingDot(icon: step.status.icon);
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: step.isCompleted
            ? AppColors.secondary.withValues(alpha: 0.15)
            : AppColors.text.withValues(alpha: 0.06),
        shape: BoxShape.circle,
        border: Border.all(
          color: step.isCompleted
              ? AppColors.secondary
              : AppColors.text.withValues(alpha: 0.15),
        ),
      ),
      child: Icon(
        step.isCompleted ? Icons.check_rounded : step.status.icon,
        size: 18,
        color: isPending
            ? AppColors.text.withValues(alpha: 0.35)
            : AppColors.secondary,
      ),
    );
  }
}

class _PulsingDot extends StatefulWidget {
  const _PulsingDot({required this.icon});

  final IconData icon;

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.secondary
                .withValues(alpha: 0.12 + (_controller.value * 0.12)),
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.secondary, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: AppColors.secondary
                    .withValues(alpha: 0.15 + (_controller.value * 0.15)),
                blurRadius: 8 + (_controller.value * 6),
                spreadRadius: _controller.value * 2,
              ),
            ],
          ),
          child: Icon(widget.icon, size: 18, color: AppColors.secondary),
        );
      },
    );
  }
}
