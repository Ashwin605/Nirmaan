import '../models/address.dart';
import '../models/customer_order_status.dart';
import '../models/customer_profile.dart';
import 'orders_mock_data.dart';

class ProfileMockData {
  static const customer = CustomerProfile(
    name: 'Ashwin Kumar',
    phone: '9876543210',
    email: 'ashwin.kumar@email.com',
    isVerified: true,
    totalOrders: 12,
    completedOrders: 8,
    savedSuppliers: 5,
    wishlistItems: 14,
  );

  static CustomerProfile get liveStats {
    final orders = OrdersMockData.orders;
    final completed = orders
        .where((o) => o.status == CustomerOrderStatus.delivered)
        .length;

    return CustomerProfile(
      name: customer.name,
      phone: customer.phone,
      email: customer.email,
      isVerified: customer.isVerified,
      totalOrders: orders.length,
      completedOrders: completed,
      savedSuppliers: customer.savedSuppliers,
      wishlistItems: customer.wishlistItems,
    );
  }

  static const savedAddresses = [
    Address(
      id: 'addr-home',
      label: 'Home',
      name: 'Ashwin Kumar',
      phone: '9876543210',
      line1: '42, 5th Block, Koramangala',
      city: 'Bengaluru',
      pincode: '560034',
      isDefault: true,
    ),
    Address(
      id: 'addr-site',
      label: 'Site',
      name: 'Ashwin Kumar',
      phone: '9876543210',
      line1: 'Plot 18, Whitefield Industrial Area',
      city: 'Bengaluru',
      pincode: '560066',
    ),
    Address(
      id: 'addr-office',
      label: 'Office',
      name: 'Ashwin Kumar',
      phone: '9876543210',
      line1: '91 Springboard, HSR Layout',
      city: 'Bengaluru',
      pincode: '560102',
    ),
  ];

  static const savedSupplierIds = ['f1', 'n1', 'f3', 'n3', 'n5'];

  static const supportPhone = '+91 1800 123 4567';
  static const supportEmail = 'support@nirmaan.in';
}
