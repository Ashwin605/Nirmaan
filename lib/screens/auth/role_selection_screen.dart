import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/nirmaan_logo.dart';
import '../../core/widgets/role_card.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  static const _customerFeatures = [
    'Browse Suppliers',
    'Order Materials',
    'Track Orders',
    'Chat with Suppliers',
  ];

  static const _shopOwnerFeatures = [
    'Receive Orders',
    'Manage Products',
    'Track Revenue',
    'Business Dashboard',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final isCompact = Responsive.isCompact(context);
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = isCompact ? size.width : 520.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: isCompact ? 16 : 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isCompact ? size.width : 720,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _TopSection(
                        theme: theme,
                        isCompact: isCompact,
                        maxWidth: maxWidth,
                      ),
                      SizedBox(height: isCompact ? 28 : 36),
                      _CenterSection(
                        theme: theme,
                        isCompact: isCompact,
                        useSideBySide: !isCompact && size.width >= 700,
                      ),
                      SizedBox(height: isCompact ? 28 : 32),
                      _BottomSection(theme: theme),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TopSection extends StatelessWidget {
  const _TopSection({
    required this.theme,
    required this.isCompact,
    required this.maxWidth,
  });

  final ThemeData theme;
  final bool isCompact;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final logoSize = isCompact ? 64.0 : 72.0;
    final titleSize = isCompact ? 26.0 : 30.0;
    final taglineSize = isCompact ? 14.0 : 15.0;

    return Column(
      children: [
        NirmaanLogo(size: logoSize),
        const SizedBox(height: 14),
        Text(
          AppConstants.appName,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontSize: titleSize,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          AppConstants.tagline,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: taglineSize,
            fontWeight: FontWeight.w500,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _CenterSection extends StatelessWidget {
  const _CenterSection({
    required this.theme,
    required this.isCompact,
    required this.useSideBySide,
  });

  final ThemeData theme;
  final bool isCompact;
  final bool useSideBySide;

  @override
  Widget build(BuildContext context) {
    final titleSize = isCompact ? 22.0 : 26.0;
    final subtitleSize = isCompact ? 15.0 : 16.0;

    final customerCard = RoleCard(
      icon: Icons.home_work_rounded,
      title: 'Customer',
      description:
          'Browse nearby building material suppliers, compare products, place orders and track deliveries.',
      features: RoleSelectionScreen._customerFeatures,
      buttonLabel: 'Continue as Customer',
      accentColor: AppColors.primary,
      animationDelay: const Duration(milliseconds: 80),
      onContinue: () => context.go('/customer-login'),
    );

    final shopOwnerCard = RoleCard(
      icon: Icons.storefront_rounded,
      title: 'Shop Owner',
      description:
          'Manage your shop, receive customer orders, update products and grow your business.',
      features: RoleSelectionScreen._shopOwnerFeatures,
      buttonLabel: 'Continue as Shop Owner',
      accentColor: AppColors.secondary,
      animationDelay: const Duration(milliseconds: 200),
      onContinue: () => context.go('/shop-login'),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Welcome to Nirmaan',
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontSize: titleSize,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Choose how you want to continue',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontSize: subtitleSize,
            color: AppColors.textMuted,
            height: 1.4,
          ),
        ),
        SizedBox(height: isCompact ? 20 : 28),
        if (useSideBySide)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: customerCard),
                const SizedBox(width: 16),
                Expanded(child: shopOwnerCard),
              ],
            ),
          )
        else ...[
          customerCard,
          const SizedBox(height: 16),
          shopOwnerCard,
        ],
      ],
    );
  }
}

class _BottomSection extends StatelessWidget {
  const _BottomSection({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final linkStyle = theme.textTheme.bodySmall?.copyWith(
      color: AppColors.primary,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
      decorationColor: AppColors.primary.withValues(alpha: 0.5),
    );

    final mutedStyle = theme.textTheme.bodySmall?.copyWith(
      color: AppColors.textMuted,
      height: 1.4,
    );

    return Column(
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          runSpacing: 4,
          children: [
            Semantics(
              button: true,
              label: 'Privacy Policy',
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  child: Text('Privacy Policy', style: linkStyle),
                ),
              ),
            ),
            Text('•', style: mutedStyle),
            Semantics(
              button: true,
              label: 'Terms and Conditions',
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  child: Text('Terms & Conditions', style: linkStyle),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Version ${AppConstants.version}',
          style: mutedStyle,
        ),
      ],
    );
  }
}
