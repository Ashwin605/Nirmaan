import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/order_tracking_status.dart';
import '../models/placed_order.dart';

class OrderTrackingProvider extends ChangeNotifier {
  OrderTrackingProvider(this.order) {
    _steps = _buildInitialSteps();
    _steps[0] = _steps[0].copyWith(
      isActive: true,
      timestamp: order.placedAt,
    );
    _startLiveUpdates();
  }

  final PlacedOrder order;
  Timer? _timer;
  int _currentStepIndex = 0;
  late List<OrderTrackingStep> _steps;

  List<OrderTrackingStep> get steps => List.unmodifiable(_steps);

  OrderTrackingStep get currentStep => _steps[_currentStepIndex];

  bool get isDelivered =>
      currentStep.status == OrderTrackingStatus.delivered;

  String get etaLabel {
    if (isDelivered) return 'Delivered';
    if (currentStep.status == OrderTrackingStatus.outForDelivery) {
      return 'Arriving in ~25 min';
    }
    return 'Estimated delivery today';
  }

  static const _updateInterval = Duration(seconds: 4);

  static const _stepDefinitions = [
    (
      OrderTrackingStatus.placed,
      'Order placed',
      'We received your order and payment details.',
    ),
    (
      OrderTrackingStatus.confirmed,
      'Order confirmed',
      'The supplier confirmed availability of your materials.',
    ),
    (
      OrderTrackingStatus.packed,
      'Being packed',
      'Items are being loaded and checked for dispatch.',
    ),
    (
      OrderTrackingStatus.outForDelivery,
      'Out for delivery',
      'Your order is on the way to the delivery address.',
    ),
    (
      OrderTrackingStatus.delivered,
      'Delivered',
      'Materials were delivered successfully.',
    ),
  ];

  List<OrderTrackingStep> _buildInitialSteps() {
    return _stepDefinitions
        .map(
          (step) => OrderTrackingStep(
            status: step.$1,
            title: step.$2,
            subtitle: step.$3,
          ),
        )
        .toList();
  }

  void _startLiveUpdates() {
    _timer = Timer.periodic(_updateInterval, (_) => _advanceStep());
  }

  void _advanceStep() {
    if (_currentStepIndex >= _steps.length - 1) {
      _timer?.cancel();
      return;
    }

    final now = DateTime.now();
    _steps[_currentStepIndex] = _steps[_currentStepIndex].copyWith(
      isCompleted: true,
      isActive: false,
      timestamp: now,
    );

    _currentStepIndex++;
    _markStepActive(_currentStepIndex);

    if (_currentStepIndex == _steps.length - 1) {
      _steps[_currentStepIndex] = _steps[_currentStepIndex].copyWith(
        isCompleted: true,
        isActive: false,
        timestamp: now,
      );
      _timer?.cancel();
    }

    notifyListeners();
  }

  void _markStepActive(int index) {
    _steps[index] = _steps[index].copyWith(
      isActive: true,
      timestamp: DateTime.now(),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
