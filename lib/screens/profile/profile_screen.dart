import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/data/profile_mock_data.dart';
import '../../core/models/customer_profile.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/profile_header.dart';
import '../../core/widgets/profile_menu_tile.dart';
import '../../core/widgets/profile_stat_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.onMyOrdersTap,
  });

  final VoidCallback? onMyOrdersTap;

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text(message),
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('Log out?'),
        content: const Text(
          'You will return to the welcome screen and need to sign in again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text('Log out'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = ProfileMockData.liveStats;
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                16,
                horizontalPadding,
                24,
              ),
              children: [
                Text(
                  'Profile',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                        letterSpacing: -0.3,
                      ),
                ),
                const SizedBox(height: 16),
                ProfileHeader(
                  profile: profile,
                  onEditProfile: () => context.push('/edit-profile'),
                ),
                const SizedBox(height: 20),
                _StatsRow(profile: profile, onMyOrdersTap: onMyOrdersTap),
                const SizedBox(height: 24),
                ProfileSectionCard(
                  title: 'Quick Actions',
                  children: [
                    ProfileMenuTile(
                      icon: Icons.receipt_long_outlined,
                      iconColor: AppColors.secondary,
                      title: 'My Orders',
                      subtitle: '${profile.totalOrders} orders placed',
                      onTap: onMyOrdersTap,
                    ),
                    ProfileMenuTile(
                      icon: Icons.storefront_outlined,
                      title: 'Saved Suppliers',
                      subtitle: '${profile.savedSuppliers} favourite shops',
                      onTap: () => context.push('/saved-suppliers'),
                    ),
                    ProfileMenuTile(
                      icon: Icons.location_on_outlined,
                      title: 'Saved Addresses',
                      subtitle: '${ProfileMockData.savedAddresses.length} delivery locations',
                      onTap: () => context.push('/addresses'),
                    ),
                    ProfileMenuTile(
                      icon: Icons.favorite_outline_rounded,
                      iconColor: const Color(0xFFEC4899),
                      title: 'Wishlist',
                      subtitle: '${profile.wishlistItems} saved products',
                      onTap: () => context.push('/wishlist'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ProfileSectionCard(
                  title: 'Account Settings',
                  children: [
                    ProfileMenuTile(
                      icon: Icons.person_outline_rounded,
                      title: 'Personal Information',
                      onTap: () => context.push('/edit-profile'),
                    ),
                    ProfileMenuTile(
                      icon: Icons.home_work_outlined,
                      title: 'Manage Addresses',
                      onTap: () => context.push('/addresses'),
                    ),
                    ProfileMenuTile(
                      icon: Icons.notifications_outlined,
                      title: 'Notification Preferences',
                      onTap: () => _showSnack(
                        context,
                        'Notification settings coming soon',
                      ),
                    ),
                    ProfileMenuTile(
                      icon: Icons.language_rounded,
                      title: 'Language Selection',
                      subtitle: 'English',
                      onTap: () => _showLanguageSheet(context),
                    ),
                    ProfileMenuTile(
                      icon: Icons.lock_outline_rounded,
                      title: 'Security & Privacy',
                      onTap: () => _showSnack(
                        context,
                        'Security settings coming soon',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ProfileSectionCard(
                  title: 'Support & Legal',
                  children: [
                    ProfileMenuTile(
                      icon: Icons.help_outline_rounded,
                      iconColor: AppColors.secondary,
                      title: 'Help & Support',
                      onTap: () => context.push('/help-support'),
                    ),
                    ProfileMenuTile(
                      icon: Icons.description_outlined,
                      title: 'Terms & Conditions',
                      onTap: () => _showSnack(context, 'Terms & Conditions'),
                    ),
                    ProfileMenuTile(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy Policy',
                      onTap: () => _showSnack(context, 'Privacy Policy'),
                    ),
                    ProfileMenuTile(
                      icon: Icons.info_outline_rounded,
                      title: 'About Nirmaan',
                      subtitle: 'Version ${AppConstants.version}',
                      onTap: () => _showAboutSheet(context),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ProfileSectionCard(
                  title: 'Account',
                  children: [
                    ProfileMenuTile(
                      icon: Icons.logout_rounded,
                      title: 'Logout',
                      showChevron: false,
                      isDestructive: true,
                      onTap: () => _confirmLogout(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLanguageSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Language',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.check_circle_rounded,
                      color: AppColors.secondary),
                  title: const Text('English'),
                  onTap: () => Navigator.pop(context),
                ),
                ListTile(
                  leading: Icon(Icons.circle_outlined,
                      color: AppColors.textMuted.withValues(alpha: 0.5)),
                  title: const Text('हिन्दी (Coming soon)'),
                  enabled: false,
                  onTap: () {},
                ),
                ListTile(
                  leading: Icon(Icons.circle_outlined,
                      color: AppColors.textMuted.withValues(alpha: 0.5)),
                  title: const Text('ಕನ್ನಡ (Coming soon)'),
                  enabled: false,
                  onTap: () {},
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAboutSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.foundation_rounded,
                    color: Colors.white,
                    size: 34,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppConstants.appName,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  AppConstants.tagline,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Version ${AppConstants.version}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                      ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Nirmaan connects customers with trusted local building material suppliers across your city.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.text,
                        height: 1.5,
                      ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({
    required this.profile,
    this.onMyOrdersTap,
  });

  final CustomerProfile profile;
  final VoidCallback? onMyOrdersTap;

  @override
  Widget build(BuildContext context) {
    final isCompact = Responsive.isCompact(context);

    final cards = [
      ProfileStatCard(
        value: '${profile.totalOrders}',
        label: 'Total Orders',
        icon: Icons.receipt_long_outlined,
        iconColor: AppColors.primary,
        onTap: onMyOrdersTap,
      ),
      ProfileStatCard(
        value: '${profile.completedOrders}',
        label: 'Completed',
        icon: Icons.check_circle_outline_rounded,
        iconColor: const Color(0xFF059669),
        onTap: onMyOrdersTap,
      ),
      ProfileStatCard(
        value: '${profile.savedSuppliers}',
        label: 'Saved Suppliers',
        icon: Icons.storefront_outlined,
        iconColor: AppColors.secondary,
        onTap: () => context.push('/saved-suppliers'),
      ),
      ProfileStatCard(
        value: '${profile.wishlistItems}',
        label: 'Wishlist',
        icon: Icons.favorite_border_rounded,
        iconColor: const Color(0xFFEC4899),
        onTap: () => context.push('/wishlist'),
      ),
    ];

    if (isCompact) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(child: cards[0]),
              const SizedBox(width: 10),
              Expanded(child: cards[1]),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: cards[2]),
              const SizedBox(width: 10),
              Expanded(child: cards[3]),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(child: cards[i]),
        ],
      ],
    );
  }
}
