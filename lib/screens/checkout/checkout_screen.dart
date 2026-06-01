import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/models/placed_order.dart';
import '../../core/providers/cart_provider.dart';
import '../../core/providers/checkout_provider.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/address_selector.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/order_summary.dart';
import '../../core/widgets/payment_method_selector.dart';
import '../../core/widgets/section_header.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool _isPlacingOrder = false;

  Future<void> _placeOrder(
    CartProvider cart,
    CheckoutProvider checkout,
  ) async {
    if (cart.isEmpty || checkout.selectedAddress == null || _isPlacingOrder) {
      return;
    }

    setState(() => _isPlacingOrder = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    final order = PlacedOrder(
      id: checkout.generateOrderId(),
      items: List.from(cart.items),
      address: checkout.selectedAddress!,
      paymentMethod: checkout.selectedPayment,
      subtotal: cart.subtotal,
      deliveryFee: cart.deliveryFee,
      total: cart.total,
      placedAt: DateTime.now(),
    );

    cart.clearCart();
    setState(() => _isPlacingOrder = false);

    context.go('/order-confirmation', extra: order);
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Checkout',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Consumer2<CartProvider, CheckoutProvider>(
        builder: (context, cart, checkout, _) {
          if (cart.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Your cart is empty'),
                  const SizedBox(height: 16),
                  CustomButton(
                    label: 'Back to cart',
                    onPressed: () => context.go('/cart'),
                  ),
                ],
              ),
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        8,
                        horizontalPadding,
                        16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SectionHeader(title: 'Delivery address'),
                          const SizedBox(height: 12),
                          AddressSelector(
                            addresses: checkout.addresses,
                            selectedAddressId: checkout.selectedAddress?.id,
                            onAddressSelected: checkout.selectAddress,
                            onAddAddress: checkout.addAddress,
                            onRemoveAddress: checkout.removeAddress,
                          ),
                          const SizedBox(height: 24),
                          const SectionHeader(title: 'Payment method'),
                          const SizedBox(height: 12),
                          PaymentMethodSelector(
                            selectedPayment: checkout.selectedPayment,
                            onPaymentSelected: checkout.selectPayment,
                          ),
                          const SizedBox(height: 24),
                          OrderSummary(
                            subtotal: cart.subtotal,
                            deliveryFee: cart.deliveryFee,
                            total: cart.total,
                            itemCount: cart.totalQuantity,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      12,
                      horizontalPadding,
                      16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.text.withValues(alpha: 0.06),
                          blurRadius: 16,
                          offset: const Offset(0, -4),
                        ),
                      ],
                    ),
                    child: SafeArea(
                      top: false,
                      child: CustomButton(
                        label: 'Place order · ₹${cart.total.toStringAsFixed(0)}',
                        icon: Icons.check_circle_outline_rounded,
                        isLoading: _isPlacingOrder,
                        onPressed: checkout.selectedAddress == null
                            ? null
                            : () => _placeOrder(cart, checkout),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
