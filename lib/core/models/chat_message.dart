import 'package:flutter/material.dart';

enum ChatSender { user, supplier }

enum ChatAttachmentType { image, document, location }

class ChatAttachment {
  const ChatAttachment({
    required this.type,
    required this.label,
    required this.icon,
  });

  final ChatAttachmentType type;
  final String label;
  final IconData icon;
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.sender,
    required this.sentAt,
    this.attachment,
  });

  final String id;
  final String text;
  final ChatSender sender;
  final DateTime sentAt;
  final ChatAttachment? attachment;

  bool get isMe => sender == ChatSender.user;
}
