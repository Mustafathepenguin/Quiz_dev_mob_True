import 'package:flutter/material.dart';

import '../donnees/page_questions.dart';
import 'page_score.dart';

class PageQuestion extends StatefulWidget {
  const PageQuestion({super.key});

  @override
  State<PageQuestion> createState() => _PageQuestionState();
}

class _PageQuestionState extends State<PageQuestion> {
  int _indexQuestion = 0;
  int _score = 0;
  final List<int> _reponses = [];

  void _repondre(int indexChoix) {
    final question = questions[_indexQuestion];
    _reponses.add(indexChoix);

    if (indexChoix == question.bonneReponse) {
      _score++;
    }

    if (_indexQuestion < questions.length - 1) {
      setState(() {
        _indexQuestion++;
      });
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PageScore(score: _score, reponses: List<int>.from(_reponses)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: Text('Aucune question disponible')),
      );
    }

    final question = questions[_indexQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${_indexQuestion + 1}/${questions.length}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(question.texte, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            for (int i = 0; i < question.choix.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ElevatedButton(
                  onPressed: () => _repondre(i),
                  child: Text(question.choix[i]),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
