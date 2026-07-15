// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、クイズ画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'game/quiz_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'クイズゲーム',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const QuizScreen(),
    );
  }
}
