import 'package:flutter/material.dart';

/// Neon dark palette — cyan / magenta / electric blue accents.
abstract final class NeonTokens {
  static const Color voidBlack = Color(0xFF050508);
  static const Color ink = Color(0xFF0C0C14);
  static const Color surface = Color(0xFF12121C);
  static const Color surfaceElevated = Color(0xFF181824);

  static const Color cyan = Color(0xFF22D3EE);
  static const Color magenta = Color(0xFFE879F9);
  static const Color electricBlue = Color(0xFF6366F1);
  static const Color violet = Color(0xFFA855F7);

  static const Color textPrimary = Color(0xFFF4F4F8);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0xFF6B7280);

  static List<BoxShadow> neonGlow(Color color, {double blur = 24, double spread = 0}) {
    return [
      BoxShadow(
        color: color.withValues(alpha: 0.45),
        blurRadius: blur,
        spreadRadius: spread,
      ),
      BoxShadow(
        color: color.withValues(alpha: 0.2),
        blurRadius: blur * 1.6,
        spreadRadius: spread,
      ),
    ];
  }

  static LinearGradient userBubbleBorder = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [cyan, electricBlue, magenta],
  );

  static LinearGradient aiBubbleBorder = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      electricBlue.withValues(alpha: 0.9),
      violet.withValues(alpha: 0.85),
    ],
  );

  static LinearGradient meshBackground = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF080810),
      Color(0xFF0D0B18),
      Color(0xFF0A1018),
    ],
    stops: [0.0, 0.55, 1.0],
  );
}
