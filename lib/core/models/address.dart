class Address {
  const Address({
    required this.id,
    required this.label,
    required this.name,
    required this.phone,
    required this.line1,
    required this.city,
    required this.pincode,
    this.isDefault = false,
  });

  final String id;
  final String label;
  final String name;
  final String phone;
  final String line1;
  final String city;
  final String pincode;
  final bool isDefault;

  String get fullAddress => '$line1, $city - $pincode';

  Address copyWith({
    String? id,
    String? label,
    String? name,
    String? phone,
    String? line1,
    String? city,
    String? pincode,
    bool? isDefault,
  }) {
    return Address(
      id: id ?? this.id,
      label: label ?? this.label,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      line1: line1 ?? this.line1,
      city: city ?? this.city,
      pincode: pincode ?? this.pincode,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
