import 'package:flutter/material.dart';

import '../modele/page_question.dart';
import 'page_score.dart';

class PageQuestion extends StatefulWidget {
  final List<Question> liste; // les questions du niveau choisi
  const PageQuestion({super.key, required this.liste});

  @override
  State<PageQuestion> createState() => _PageQuestionState();
}

class _PageQuestionState extends State<PageQuestion> {
  int _index = 0;
  int _score = 0;
  final List<int> _reponses = [];

  void _repondre(int choix) {
    _reponses.add(choix);
    if (choix == widget.liste[_index].bonneReponse) {
      _score++;
    }

    if (_index < widget.liste.length - 1) {
      setState(() => _index++);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PageScore(
            score: _score,
            questions: widget.liste,
            reponses: List<int>.unmodifiable(_reponses),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.liste.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: const Center(child: Text('Aucune question dans ce niveau.')),
      );
    }

    final question = widget.liste[_index];
    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${_index + 1} / ${widget.liste.length}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(question.texte, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 20),
          for (int i = 0; i < question.choix.length; i++)
            ElevatedButton(
              onPressed: () => _repondre(i),
              child: Text(question.choix[i]),
            ),
        ],
      ),
    );
  }
}
