import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/models/user_role.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/nirmaan_logo.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.role,
  });

  final UserRole role;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  UserRole get _role => widget.role;

  Color get _accentColor => _role == UserRole.customer
      ? AppColors.primary
      : AppColors.secondary;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (!_formKey.currentState!.validate()) return;

    final phone = _phoneController.text.trim();
    final roleParam = _role.name;
    context.push(
      '/otp?phone=${Uri.encodeComponent(phone)}&role=$roleParam',
    );
  }

  void _onBack() {
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCompact = Responsive.isCompact(context);
    final horizontalPadding = Responsive.horizontalPadding(context);
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: _onBack,
          icon: const Icon(Icons.arrow_back_rounded),
          color: AppColors.text,
          tooltip: 'Back to role selection',
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 8,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isCompact ? size.width * 0.9 : 420,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _LoginHeader(
                      role: _role,
                      accentColor: _accentColor,
                      titleSize: isCompact
                          ? (size.width * 0.07).clamp(24.0, 32.0)
                          : 30,
                      subtitleSize: isCompact
                          ? (size.width * 0.038).clamp(14.0, 16.0)
                          : 16,
                    ),
                    SizedBox(height: size.height * 0.05),
                    CustomTextField(
                      controller: _phoneController,
                      label: 'Phone number',
                      hint: 'Enter 10-digit mobile number',
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      prefixIcon: Icon(
                        Icons.phone_android_rounded,
                        color: _accentColor,
                      ),
                      prefixText: '+91 ',
                      maxLength: 10,
                      autofocus: true,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      validator: Validators.phone,
                      onFieldSubmitted: (_) => _onContinue(),
                    ),
                    SizedBox(height: size.height * 0.04),
                    CustomButton(
                      label: 'Continue',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: _onContinue,
                      variant: _role == UserRole.shopOwner
                          ? CustomButtonVariant.secondary
                          : CustomButtonVariant.primary,
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'By continuing, you agree to our Terms of Service and Privacy Policy.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader({
    required this.role,
    required this.accentColor,
    required this.titleSize,
    required this.subtitleSize,
  });

  final UserRole role;
  final Color accentColor;
  final double titleSize;
  final double subtitleSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCustomer = role == UserRole.customer;

    final title = isCustomer
        ? 'Customer Sign In'
        : 'Shop Owner Sign In';
    final subtitle = isCustomer
        ? 'Enter your phone number to browse suppliers and order building materials.'
        : 'Enter your phone number to manage your shop, products and customer orders.';
    final icon = isCustomer
        ? Icons.home_work_rounded
        : Icons.storefront_rounded;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const NirmaanLogo(size: 48),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 16, color: accentColor),
                  const SizedBox(width: 6),
                  Text(
                    role.displayName,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          title,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontSize: titleSize,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontSize: subtitleSize,
            color: AppColors.textMuted,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          AppConstants.appName,
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppColors.textMuted.withValues(alpha: 0.8),
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}
