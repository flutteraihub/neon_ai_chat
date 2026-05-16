enum MessageRole { user, assistant }

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.role,
    required this.timestamp,
  });

  final String id;
  final String text;
  final MessageRole role;
  final DateTime timestamp;
}
