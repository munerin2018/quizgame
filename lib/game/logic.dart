// =============================================================
// logic.dart
// クイズゲームの計算部分（純粋なロジック）。
//   ・正誤判定
//   ・成績（正解率）の計算
//   ・データの健全性チェック
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

import 'models.dart';

// 選んだ番号 selected が、その問題の正解かどうか。
bool isCorrect(Question q, int selected) => q.correctIndex == selected;

// 正解率（%）。問題数が0なら0。
double accuracyPercent(int correct, int total) {
  if (total <= 0) return 0;
  return correct / total * 100.0;
}

// 成績に応じたひとことコメント。
String rankComment(int correct, int total) {
  final p = accuracyPercent(correct, total);
  if (p >= 100) return 'パーフェクト！🎉';
  if (p >= 70) return 'すばらしい！😊';
  if (p >= 40) return 'もう少し！💪';
  return 'またチャレンジしてね！';
}

// 問題データが正しいか（選択肢4つ・正解番号が範囲内）。
bool isValidQuestion(Question q) {
  return q.choices.length == 4 &&
      q.correctIndex >= 0 &&
      q.correctIndex < q.choices.length;
}
