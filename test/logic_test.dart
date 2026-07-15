// ロジック（logic.dart）と問題データの自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:quizgame/game/logic.dart';
import 'package:quizgame/game/models.dart';
import 'package:quizgame/game/questions.dart';

void main() {
  const q = Question('1+1は？', ['1', '2', '3', '4'], 1);

  group('正誤判定', () {
    test('正解番号を選べばtrue', () {
      expect(isCorrect(q, 1), isTrue);
    });
    test('違えばfalse', () {
      expect(isCorrect(q, 0), isFalse);
    });
  });

  group('正解率', () {
    test('全問正解で100%', () {
      expect(accuracyPercent(10, 10), 100);
    });
    test('半分で50%', () {
      expect(accuracyPercent(5, 10), 50);
    });
    test('0問なら0%', () {
      expect(accuracyPercent(0, 0), 0);
    });
  });

  group('コメント', () {
    test('満点はパーフェクト', () {
      expect(rankComment(10, 10), contains('パーフェクト'));
    });
  });

  group('問題データ', () {
    test('全問が4択・正解番号が範囲内', () {
      for (final question in questions) {
        expect(isValidQuestion(question), isTrue);
      }
    });
    test('問題が1問以上ある', () {
      expect(questions.isNotEmpty, isTrue);
    });
  });
}
