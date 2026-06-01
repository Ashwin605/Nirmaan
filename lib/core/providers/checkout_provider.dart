import 'package:flutter/foundation.dart';

import '../models/address.dart';
import '../models/payment_method.dart';

class CheckoutProvider extends ChangeNotifier {
  CheckoutProvider() {
    _addresses = List<Address>.from(_defaultAddresses);
    _selectedAddressId = _addresses.firstWhere((a) => a.isDefault).id;
    _selectedPayment = PaymentMethod.upi;
  }

  static const _defaultAddresses = [
    Address(
      id: 'addr-1',
      label: 'Home',
      name: 'Ashwin Kumar',
      phone: '9876543210',
      line1: '42, 5th Block, Koramangala',
      city: 'Bengaluru',
      pincode: '560034',
      isDefault: true,
    ),
    Address(
      id: 'addr-2',
      label: 'Site',
      name: 'Ashwin Kumar',
      phone: '9876543210',
      line1: 'Plot 18, Whitefield Industrial Area',
      city: 'Bengaluru',
      pincode: '560066',
    ),
  ];

  List<Address> _addresses = [];
  String? _selectedAddressId;
  PaymentMethod _selectedPayment = PaymentMethod.upi;

  List<Address> get addresses => List.unmodifiable(_addresses);

  Address? get selectedAddress {
    if (_selectedAddressId == null) return null;
    for (final address in _addresses) {
      if (address.id == _selectedAddressId) return address;
    }
    return null;
  }

  PaymentMethod get selectedPayment => _selectedPayment;

  void selectAddress(String addressId) {
    if (_addresses.any((address) => address.id == addressId)) {
      _selectedAddressId = addressId;
      notifyListeners();
    }
  }

  void selectPayment(PaymentMethod payment) {
    _selectedPayment = payment;
    notifyListeners();
  }

  void addAddress(Address address) {
    _addresses.add(address);
    _selectedAddressId = address.id;
    notifyListeners();
  }

  void removeAddress(String addressId) {
    if (_addresses.length <= 1) return;

    _addresses.removeWhere((address) => address.id == addressId);
    if (_selectedAddressId == addressId) {
      _selectedAddressId = _addresses.first.id;
    }
    notifyListeners();
  }

  String generateOrderId() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return 'BM${timestamp.toString().substring(timestamp.toString().length - 8)}';
  }
}
