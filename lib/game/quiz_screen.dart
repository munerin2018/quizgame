// =============================================================
// quiz_screen.dart
// クイズゲーム本体（画面・出題・採点）。
//   ・4択問題を順に出題
//   ・選んだら正誤を表示し、次へ
//   ・最後に正解数と正解率、コメントを表示
// 採点計算は logic.dart、問題データは questions.dart に分けています。
// =============================================================

import 'package:flutter/material.dart';

import 'logic.dart';
import 'models.dart';
import 'questions.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0; // 今の問題番号
  int _correct = 0; // 正解数
  int? _selected; // 選んだ番号（未回答は null）
  bool _finished = false;

  Question get _current => questions[_index];

  // 選択肢を選んだとき
  void _choose(int i) {
    if (_selected != null) return; // すでに回答済み
    setState(() {
      _selected = i;
      if (isCorrect(_current, i)) _correct++;
    });
  }

  // 次の問題へ（最後なら結果へ）
  void _next() {
    if (_index + 1 >= questions.length) {
      setState(() => _finished = true);
    } else {
      setState(() {
        _index++;
        _selected = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _correct = 0;
      _selected = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('クイズゲーム')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: _finished ? _buildResult() : _buildQuestion(),
      ),
    );
  }

  Widget _buildQuestion() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 進捗
        Text('第 ${_index + 1} 問 / ${questions.length}　（正解 $_correct）',
            style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 16),
        // 問題文
        Text(_current.question,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 24),
        // 選択肢
        ...List.generate(_current.choices.length, (i) => _buildChoice(i)),
        const Spacer(),
        // 回答後に次へボタン
        if (_selected != null)
          ElevatedButton(
            onPressed: _next,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(_index + 1 >= questions.length ? '結果を見る' : '次の問題'),
          ),
      ],
    );
  }

  Widget _buildChoice(int i) {
    final answered = _selected != null;
    final isAnswerCorrect = i == _current.correctIndex;
    final isPicked = i == _selected;

    // 回答後の色分け：正解=緑、選んで不正解=赤、それ以外=通常
    Color? bg;
    if (answered) {
      if (isAnswerCorrect) {
        bg = Colors.green.shade100;
      } else if (isPicked) {
        bg = Colors.red.shade100;
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: OutlinedButton(
        onPressed: answered ? null : () => _choose(i),
        style: OutlinedButton.styleFrom(
          backgroundColor: bg,
          padding: const EdgeInsets.symmetric(vertical: 14),
          alignment: Alignment.centerLeft,
          disabledForegroundColor: Colors.black87,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(_current.choices[i], style: const TextStyle(fontSize: 16)),
            ),
            if (answered && isAnswerCorrect)
              const Icon(Icons.circle, color: Colors.green, size: 18),
            if (answered && isPicked && !isAnswerCorrect)
              const Icon(Icons.close, color: Colors.red, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildResult() {
    final p = accuracyPercent(_correct, questions.length);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('結果', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text('$_correct / ${questions.length} 問 正解',
              style: const TextStyle(fontSize: 22)),
          Text('正解率 ${p.toStringAsFixed(0)}%',
              style: const TextStyle(fontSize: 18, color: Colors.black54)),
          const SizedBox(height: 12),
          Text(rankComment(_correct, questions.length),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _restart,
            icon: const Icon(Icons.replay),
            label: const Text('もう一度'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
