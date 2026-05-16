import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/chat_message.dart';
import '../theme/neon_tokens.dart';
import '../widgets/appear_animation.dart';
import '../widgets/chat_input_bar.dart';
import '../widgets/message_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final Random _rand = Random();
  final ScrollController _scroll = ScrollController();
  final List<ChatMessage> _messages = [];

  String _newId() =>
      'm_${DateTime.now().microsecondsSinceEpoch}_${_rand.nextInt(1 << 30)}';

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _messages.addAll([
      ChatMessage(
        id: _newId(),
        role: MessageRole.assistant,
        text:
            "I'm your neon assistant — ask anything. Messages animate in smoothly, "
            'and the composer glows when you start typing.',
        timestamp: now.subtract(const Duration(minutes: 2)),
      ),
      ChatMessage(
        id: _newId(),
        role: MessageRole.user,
        text: 'Show me a futuristic dark UI with neon edges like this demo.',
        timestamp: now.subtract(const Duration(minutes: 1)),
      ),
      ChatMessage(
        id: _newId(),
        role: MessageRole.assistant,
        text:
            'You got it: gradient borders, soft mesh background, and WhatsApp-style '
            'corner radii — tuned for a calm ChatGPT-meets-messenger feel.',
        timestamp: now.subtract(const Duration(seconds: 40)),
      ),
    ]);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _onSend(String text) {
    setState(() {
      _messages.add(
        ChatMessage(
          id: _newId(),
          role: MessageRole.user,
          text: text,
          timestamp: DateTime.now(),
        ),
      );
    });
    _scrollToEnd();
    // Simulated assistant reply for UI demo.
    Future<void>.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      setState(() {
        _messages.add(
          ChatMessage(
            id: _newId(),
            role: MessageRole.assistant,
            text:
                'Received: "$text"\n\n(This is a static demo — wire your model API here.)',
            timestamp: DateTime.now(),
          ),
        );
      });
      _scrollToEnd();
    });
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent + 80,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NeonTokens.voidBlack,
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: NeonTokens.meshBackground),
            ),
          ),
          Positioned(
            top: -120,
            right: -80,
            child: _GlowOrb(
              color: NeonTokens.electricBlue.withValues(alpha: 0.35),
              size: 280,
            ),
          ),
          Positioned(
            bottom: 80,
            left: -100,
            child: _GlowOrb(
              color: NeonTokens.magenta.withValues(alpha: 0.28),
              size: 320,
            ),
          ),
          CustomScrollView(
            controller: _scroll,
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                pinned: true,
                floating: false,
                elevation: 0,
                backgroundColor: NeonTokens.voidBlack.withValues(alpha: 0.65),
                surfaceTintColor: Colors.transparent,
                flexibleSpace: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    child: Container(
                      color: NeonTokens.voidBlack.withValues(alpha: 0.35),
                    ),
                  ),
                ),
                title: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: NeonTokens.userBubbleBorder,
                        boxShadow: NeonTokens.neonGlow(NeonTokens.cyan, blur: 16),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          color: Color(0xFF0A0A12),
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nean AI app',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: NeonTokens.textPrimary,
                            letterSpacing: 0.2,
                          ),
                        ),
                        Text(
                          'Online · Neon mesh',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            color: NeonTokens.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                actions: [
                  IconButton(
                    tooltip: 'More',
                    onPressed: () {},
                    icon: Icon(
                      Icons.more_horiz_rounded,
                      color: NeonTokens.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 4),
                ],
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 140),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final msg = _messages[index];
                      final staggerMs = (index * 55).clamp(0, 480);
                      return AppearAnimation(
                        key: ValueKey(msg.id),
                        delay: Duration(milliseconds: staggerMs),
                        duration: const Duration(milliseconds: 380),
                        verticalOffset: msg.role == MessageRole.user ? 0.06 : 0.08,
                        child: MessageBubble(message: msg),
                      );
                    },
                    childCount: _messages.length,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: AppearAnimation(
              delay: const Duration(milliseconds: 120),
              duration: const Duration(milliseconds: 500),
              verticalOffset: 0.12,
              child: ChatInputBar(onSend: _onSend),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({
    required this.color,
    required this.size,
  });

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            BoxShadow(
              color: color,
              blurRadius: size * 0.6,
              spreadRadius: size * 0.05,
            ),
          ],
        ),
      ),
    );
  }
}
