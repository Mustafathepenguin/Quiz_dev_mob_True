import 'package:flutter/material.dart';

class PageScore extends StatelessWidget {
  final int score;
  final List<int> reponses;

  const PageScore({super.key, required this.score, required this.reponses});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Score')));
  }
}