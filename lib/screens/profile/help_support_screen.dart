import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/profile_mock_data.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/profile_menu_tile.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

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
          'Help & Support',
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
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.secondary.withValues(alpha: 0.15),
                      Colors.white,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.support_agent_rounded,
                      size: 48,
                      color: AppColors.secondary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'We are here to help',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Get assistance with orders, deliveries, payments and supplier issues.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textMuted,
                            height: 1.45,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ProfileSectionCard(
                title: 'Contact Us',
                children: [
                  ProfileMenuTile(
                    icon: Icons.phone_in_talk_outlined,
                    title: 'Call Support',
                    subtitle: ProfileMockData.supportPhone,
                    onTap: () => _showSnack(context, 'Calling support...'),
                  ),
                  ProfileMenuTile(
                    icon: Icons.email_outlined,
                    title: 'Email Support',
                    subtitle: ProfileMockData.supportEmail,
                    onTap: () => _showSnack(context, 'Opening email...'),
                  ),
                  ProfileMenuTile(
                    icon: Icons.chat_bubble_outline_rounded,
                    title: 'Live Chat',
                    subtitle: 'Available 8 AM – 9 PM',
                    iconColor: AppColors.secondary,
                    onTap: () => _showSnack(context, 'Live chat coming soon'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ProfileSectionCard(
                title: 'FAQs',
                children: const [
                  _FaqTile(
                    question: 'How do I track my material delivery?',
                    answer:
                        'Open My Orders, select your order and tap Track Order to see live status updates.',
                  ),
                  _FaqTile(
                    question: 'Can I order from multiple suppliers?',
                    answer:
                        'Yes. Each supplier order is managed separately with its own delivery timeline.',
                  ),
                  _FaqTile(
                    question: 'What payment methods are supported?',
                    answer:
                        'UPI, cards and cash on delivery are available at checkout.',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text(message),
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      title: Text(
        question,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.text,
            ),
      ),
      iconColor: AppColors.primary,
      collapsedIconColor: AppColors.textMuted,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              answer,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textMuted,
                    height: 1.45,
                  ),
            ),
          ),
        ),
      ],
    );
  }
}
