import '../models/chat_message.dart';

class ChatMockData {
  static List<ChatMessage> initialMessages(String supplierName) {
    final now = DateTime.now();
    return [
      ChatMessage(
        id: 'm1',
        text:
            'Hello! Welcome to $supplierName. How can we help with your project today?',
        sender: ChatSender.supplier,
        sentAt: now.subtract(const Duration(minutes: 12)),
      ),
      ChatMessage(
        id: 'm2',
        text: 'We have same-day delivery for cement and steel in your area.',
        sender: ChatSender.supplier,
        sentAt: now.subtract(const Duration(minutes: 11)),
      ),
    ];
  }

  static const supplierReplies = [
    'Thanks for reaching out! Let me check availability for you.',
    'Sure, we can arrange delivery today before 6 PM.',
    'Please share the quantity you need and I\'ll share the best price.',
    'We also have bulk discounts for orders above 50 bags.',
  ];
}
