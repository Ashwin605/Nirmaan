import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/profile_mock_data.dart';
import '../../core/models/address.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/address_selector.dart';

class AddressManagementScreen extends StatefulWidget {
  const AddressManagementScreen({super.key});

  @override
  State<AddressManagementScreen> createState() =>
      _AddressManagementScreenState();
}

class _AddressManagementScreenState extends State<AddressManagementScreen> {
  late List<Address> _addresses;
  String? _defaultId;

  @override
  void initState() {
    super.initState();
    _addresses = List<Address>.from(ProfileMockData.savedAddresses);
    for (final address in _addresses) {
      if (address.isDefault) {
        _defaultId = address.id;
        break;
      }
    }
    _defaultId ??= _addresses.isNotEmpty ? _addresses.first.id : null;
  }

  void _setDefault(String id) {
    setState(() {
      _defaultId = id;
      _addresses = _addresses
          .map((a) => a.copyWith(isDefault: a.id == id))
          .toList();
    });
  }

  void _addAddress(Address address) {
    setState(() {
      final isFirst = _addresses.isEmpty;
      _addresses.add(
        address.copyWith(isDefault: isFirst || address.isDefault),
      );
      if (isFirst) _defaultId = address.id;
    });
  }

  void _removeAddress(String id) {
    setState(() {
      _addresses.removeWhere((a) => a.id == id);
      if (_defaultId == id && _addresses.isNotEmpty) {
        _defaultId = _addresses.first.id;
        _addresses[0] = _addresses.first.copyWith(isDefault: true);
      }
    });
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Manage Addresses',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              8,
              horizontalPadding,
              24,
            ),
            children: [
              Text(
                'Delivery addresses used for material orders to your home, site or office.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textMuted,
                      height: 1.45,
                    ),
              ),
              const SizedBox(height: 16),
              AddressSelector(
                addresses: _addresses,
                selectedAddressId: _defaultId,
                onAddressSelected: _setDefault,
                onAddAddress: _addAddress,
                onRemoveAddress:
                    _addresses.length > 1 ? _removeAddress : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
