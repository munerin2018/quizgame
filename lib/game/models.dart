// =============================================================
// models.dart
// クイズゲームのデータ定義。
//   ・採点や進行の計算は logic.dart
//   ・問題データは questions.dart
//   ・画面は quiz_screen.dart
// に分けています。
// =============================================================

// 4択問題1問。
//   question      … 問題文
//   choices       … 選択肢（4つ）
//   correctIndex  … 正解の選択肢の番号（0〜3）
class Question {
  final String question;
  final List<String> choices;
  final int correctIndex;
  const Question(this.question, this.choices, this.correctIndex);
}
