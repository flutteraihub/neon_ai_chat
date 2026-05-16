import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/chat_message.dart';
import '../theme/neon_tokens.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
  });

  final ChatMessage message;

  bool get _isUser => message.role == MessageRole.user;

  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay.fromDateTime(message.timestamp).format(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Align(
        alignment: _isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.82,
          ),
          child: Column(
            crossAxisAlignment:
                _isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              _NeonBorder(
                gradient: _isUser
                    ? NeonTokens.userBubbleBorder
                    : NeonTokens.aiBubbleBorder,
                glow: _isUser ? NeonTokens.cyan : NeonTokens.electricBlue,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(22),
                  topRight: const Radius.circular(22),
                  bottomLeft: Radius.circular(_isUser ? 22 : 6),
                  bottomRight: Radius.circular(_isUser ? 6 : 22),
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: _isUser
                        ? const Color(0xFF0E1720).withValues(alpha: 0.95)
                        : const Color(0xFF101018).withValues(alpha: 0.92),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(20),
                      topRight: const Radius.circular(20),
                      bottomLeft: Radius.circular(_isUser ? 20 : 4),
                      bottomRight: Radius.circular(_isUser ? 4 : 20),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Text(
                      message.text,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15.5,
                        height: 1.45,
                        color: NeonTokens.textPrimary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: EdgeInsets.only(
                  right: _isUser ? 8 : 0,
                  left: _isUser ? 0 : 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _isUser ? 'You' : 'Assistant',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _isUser
                            ? NeonTokens.cyan.withValues(alpha: 0.85)
                            : NeonTokens.violet.withValues(alpha: 0.9),
                        letterSpacing: 0.3,
                      ),
                    ),
                    Text(
                      ' · $time',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        color: NeonTokens.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NeonBorder extends StatelessWidget {
  const _NeonBorder({
    required this.gradient,
    required this.glow,
    required this.borderRadius,
    required this.child,
  });

  final Gradient gradient;
  final Color glow;
  final BorderRadius borderRadius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: gradient,
        boxShadow: NeonTokens.neonGlow(glow, blur: 18, spread: -2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(1.25),
        child: child,
      ),
    );
  }
}
