// 画面が表示されることを確認する簡単なテストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:quizgame/main.dart';

void main() {
  testWidgets('最初の問題が表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pump();

    expect(find.text('クイズゲーム'), findsOneWidget);
    expect(find.textContaining('第 1 問'), findsOneWidget);
  });
}
