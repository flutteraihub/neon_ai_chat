import 'package:flutter_test/flutter_test.dart';

import 'package:neon_ai_chat/main.dart';

void main() {
  testWidgets('Chat shell renders', (WidgetTester tester) async {
    await tester.pumpWidget(const NeonAiChatApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.text('Nean AI app'), findsOneWidget);
  });
}
