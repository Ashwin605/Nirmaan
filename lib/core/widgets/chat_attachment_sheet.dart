import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/chat_message.dart';

class ChatAttachmentSheet extends StatelessWidget {
  const ChatAttachmentSheet({super.key});

  static Future<ChatAttachment?> show(BuildContext context) {
    return showModalBottomSheet<ChatAttachment>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const ChatAttachmentSheet(),
    );
  }

  static const _options = [
    ChatAttachment(
      type: ChatAttachmentType.image,
      label: 'Photo from gallery',
      icon: Icons.photo_library_outlined,
    ),
    ChatAttachment(
      type: ChatAttachmentType.image,
      label: 'Take a photo',
      icon: Icons.photo_camera_outlined,
    ),
    ChatAttachment(
      type: ChatAttachmentType.document,
      label: 'Share document',
      icon: Icons.insert_drive_file_outlined,
    ),
    ChatAttachment(
      type: ChatAttachmentType.location,
      label: 'Share location',
      icon: Icons.location_on_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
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
                  color: AppColors.text.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Attach',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
            ),
            const SizedBox(height: 12),
            ..._options.map(
              (option) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(option.icon, color: AppColors.primary),
                ),
                title: Text(option.label),
                onTap: () => Navigator.pop(context, option),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
