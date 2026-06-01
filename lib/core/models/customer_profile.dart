class CustomerProfile {
  const CustomerProfile({
    required this.name,
    required this.phone,
    required this.email,
    required this.isVerified,
    required this.totalOrders,
    required this.completedOrders,
    required this.savedSuppliers,
    required this.wishlistItems,
  });

  final String name;
  final String phone;
  final String email;
  final bool isVerified;
  final int totalOrders;
  final int completedOrders;
  final int savedSuppliers;
  final int wishlistItems;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return 'N';
    if (parts.length == 1) {
      return parts.first.isNotEmpty ? parts.first[0].toUpperCase() : 'N';
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  String get formattedPhone {
    if (phone.length == 10) {
      return '+91 ${phone.substring(0, 5)} ${phone.substring(5)}';
    }
    return phone;
  }
}
