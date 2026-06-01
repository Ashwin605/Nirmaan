enum UserRole {
  customer,
  shopOwner;

  String get displayName => switch (this) {
        UserRole.customer => 'Customer',
        UserRole.shopOwner => 'Shop Owner',
      };

  String get loginRoute => switch (this) {
        UserRole.customer => '/customer-login',
        UserRole.shopOwner => '/shop-login',
      };
}
