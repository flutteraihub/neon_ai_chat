import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/neon_tokens.dart';

class ChatInputBar extends StatefulWidget {
  const ChatInputBar({
    super.key,
    required this.onSend,
    this.hintText = 'Message Neon AI…',
  });

  final ValueChanged<String> onSend;
  final String hintText;

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  late AnimationController _pulse;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
    _controller.addListener(() {
      final next = _controller.text.trim().isNotEmpty;
      if (next != _hasText) setState(() => _hasText = next);
    });
  }

  @override
  void dispose() {
    _pulse.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            NeonTokens.voidBlack.withValues(alpha: 0),
            NeonTokens.voidBlack.withValues(alpha: 0.92),
          ],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 10, 16, 12 + bottomInset),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: AnimatedBuilder(
                animation: _pulse,
                builder: (context, child) {
                  final t = _hasText ? 0.35 + 0.25 * _pulse.value : 0.12;
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      gradient: LinearGradient(
                        colors: [
                          NeonTokens.cyan.withValues(alpha: t),
                          NeonTokens.magenta.withValues(alpha: t * 0.85),
                          NeonTokens.electricBlue.withValues(alpha: t * 0.9),
                        ],
                      ),
                      boxShadow: _hasText
                          ? NeonTokens.neonGlow(
                              NeonTokens.cyan,
                              blur: 20,
                              spread: -4,
                            )
                          : null,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(1.25),
                      child: Material(
                        color: NeonTokens.surfaceElevated,
                        borderRadius: BorderRadius.circular(24),
                        child: TextField(
                          controller: _controller,
                          minLines: 1,
                          maxLines: 5,
                          style: GoogleFonts.plusJakartaSans(
                            color: NeonTokens.textPrimary,
                            fontSize: 15.5,
                            height: 1.35,
                          ),
                          cursorColor: NeonTokens.cyan,
                          decoration: InputDecoration(
                            hintText: widget.hintText,
                            hintStyle: GoogleFonts.plusJakartaSans(
                              color: NeonTokens.textMuted,
                              fontSize: 15.5,
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 14,
                            ),
                          ),
                          textInputAction: TextInputAction.newline,
                          onSubmitted: (_) => _submit(),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            _SendButton(
              enabled: _hasText,
              onTap: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

class _SendButton extends StatelessWidget {
  const _SendButton({
    required this.enabled,
    required this.onTap,
  });

  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: enabled,
      label: 'Send message',
      child: Material(
        color: Colors.transparent,
        child: AnimatedScale(
          scale: enabled ? 1.0 : 0.92,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          child: AnimatedOpacity(
            opacity: enabled ? 1 : 0.45,
            duration: const Duration(milliseconds: 180),
            child: InkWell(
              onTap: enabled ? onTap : null,
              borderRadius: BorderRadius.circular(24),
              child: Ink(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: enabled
                        ? [
                            NeonTokens.cyan,
                            NeonTokens.electricBlue,
                          ]
                        : [
                            NeonTokens.textMuted,
                            NeonTokens.textMuted,
                          ],
                  ),
                  boxShadow: enabled
                      ? NeonTokens.neonGlow(NeonTokens.cyan, blur: 22)
                      : null,
                ),
                child: const SizedBox(
                  width: 52,
                  height: 52,
                  child: Icon(
                    Icons.arrow_upward_rounded,
                    color: Color(0xFF0A0A12),
                    size: 26,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
