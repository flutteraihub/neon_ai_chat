import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/chat_screen.dart';
import 'theme/neon_tokens.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: NeonTokens.voidBlack,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const NeonAiChatApp());
}

class NeonAiChatApp extends StatelessWidget {
  const NeonAiChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.dark(useMaterial3: true);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Neon AI',
      theme: base.copyWith(
        scaffoldBackgroundColor: NeonTokens.voidBlack,
        textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
          bodyColor: NeonTokens.textPrimary,
          displayColor: NeonTokens.textPrimary,
        ),
        colorScheme: base.colorScheme.copyWith(
          primary: NeonTokens.cyan,
          secondary: NeonTokens.magenta,
          surface: NeonTokens.surface,
        ),
      ),
      home: const ChatScreen(),
    );
  }
}
