import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/data/chat_mock_data.dart';
import '../../core/data/supplier_mock_data.dart';
import '../../core/models/chat_message.dart';
import '../../core/models/supplier.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/chat_input_bar.dart';
import '../../core/widgets/chat_message_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.supplierId});

  final String supplierId;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  late List<ChatMessage> _messages;
  Supplier? _supplier;
  bool _isSending = false;
  int _replyIndex = 0;

  @override
  void initState() {
    super.initState();
    _supplier = SupplierMockData.getSupplier(widget.supplierId);
    _messages = ChatMockData.initialMessages(
      _supplier?.name ?? 'Supplier',
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _sendMessage({ChatAttachment? attachment}) async {
    final text = _messageController.text.trim();
    if (text.isEmpty && attachment == null) return;

    setState(() {
      _isSending = true;
      _messages.add(
        ChatMessage(
          id: 'user-${DateTime.now().millisecondsSinceEpoch}',
          text: text,
          sender: ChatSender.user,
          sentAt: DateTime.now(),
          attachment: attachment,
        ),
      );
      _messageController.clear();
    });
    _scrollToBottom();

    await Future<void>.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    final reply = ChatMockData.supplierReplies[
        _replyIndex % ChatMockData.supplierReplies.length];
    _replyIndex++;

    setState(() {
      _isSending = false;
      _messages.add(
        ChatMessage(
          id: 'supplier-${DateTime.now().millisecondsSinceEpoch}',
          text: reply,
          sender: ChatSender.supplier,
          sentAt: DateTime.now(),
        ),
      );
    });
    _scrollToBottom();
  }

  void _handleAttachment(ChatAttachment attachment) {
    final label = switch (attachment.type) {
      ChatAttachmentType.image => 'Image attached',
      ChatAttachmentType.document => 'Project_requirements.pdf',
      ChatAttachmentType.location => 'Site location shared',
    };

    _sendMessage(
      attachment: ChatAttachment(
        type: attachment.type,
        label: label,
        icon: attachment.icon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final supplier = _supplier;
    final maxWidth = Responsive.contentMaxWidth(context);

    if (supplier == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chat')),
        body: const Center(child: Text('Supplier not found')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
          onPressed: () => context.pop(),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: supplier.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(supplier.icon, color: supplier.color, size: 22),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    supplier.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF22C55E),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Online',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.text.withValues(alpha: 0.55),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call_outlined, color: AppColors.primary),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    return ChatMessageBubble(message: _messages[index]);
                  },
                ),
              ),
              ChatInputBar(
                controller: _messageController,
                isSending: _isSending,
                onSend: () => _sendMessage(),
                onAttachmentSelected: _handleAttachment,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
