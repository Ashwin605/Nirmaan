import 'package:buildmart/screens/chat/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Chat screen shows messages, input and attachments',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(390, 840)),
          child: const ChatScreen(supplierId: 'f1'),
        ),
      ),
    );

    expect(find.text('BuildRight Mega Store'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);
    expect(find.text('Type a message...'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.byIcon(Icons.add_circle_outline_rounded), findsOneWidget);
    expect(find.byIcon(Icons.send_rounded), findsOneWidget);
    expect(find.textContaining('Welcome to BuildRight Mega Store'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Need 20 cement bags');
    await tester.tap(find.byIcon(Icons.send_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    expect(find.text('Need 20 cement bags'), findsOneWidget);
    expect(find.textContaining('Thanks for reaching out'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_circle_outline_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Attach'), findsOneWidget);
    expect(find.text('Photo from gallery'), findsOneWidget);
    expect(find.text('Share location'), findsOneWidget);

    await tester.tap(find.text('Share document'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    expect(find.text('Project_requirements.pdf'), findsOneWidget);
  });
}
