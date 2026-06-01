import 'package:flutter/material.dart';

enum PaymentMethodType { upi, card, cod }

class PaymentMethod {
  const PaymentMethod({
    required this.type,
    required this.label,
    required this.subtitle,
    required this.icon,
  });

  final PaymentMethodType type;
  final String label;
  final String subtitle;
  final IconData icon;

  static const upi = PaymentMethod(
    type: PaymentMethodType.upi,
    label: 'UPI',
    subtitle: 'Pay via Google Pay, PhonePe, Paytm',
    icon: Icons.account_balance_wallet_outlined,
  );

  static const card = PaymentMethod(
    type: PaymentMethodType.card,
    label: 'Credit / Debit Card',
    subtitle: 'Visa, Mastercard, RuPay',
    icon: Icons.credit_card_outlined,
  );

  static const cod = PaymentMethod(
    type: PaymentMethodType.cod,
    label: 'Cash on Delivery',
    subtitle: 'Pay when materials are delivered',
    icon: Icons.payments_outlined,
  );

  static const options = [upi, card, cod];
}
