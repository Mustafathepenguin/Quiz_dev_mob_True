import 'package:flutter/material.dart';

import '../modele/page_question.dart';

class PageScore extends StatelessWidget {
  final int score;
  final List<Question> questions;
  final List<int> reponses;

  const PageScore({
    super.key,
    required this.score,
    required this.questions,
    required this.reponses,
  }) : assert(questions.length == reponses.length);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultat'),
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          spacing: 20,
          children: [
            Text(
              'Votre score : $score / ${reponses.length}',
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            for (int i = 0; i < questions.length; i++)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: reponses[i] == questions[i].bonneReponse
                      ? Colors.green.shade900
                      : Colors.red.shade900,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Text(
                      '${i + 1}. ${questions[i].texte}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Votre réponse : ${questions[i].choix[reponses[i]]}',
                      style: const TextStyle(color: Colors.white),
                    ),
                    Text(
                      'Bonne réponse : '
                      '${questions[i].choix[questions[i].bonneReponse]}',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text("Retour à l'accueil"),
            ),
          ],
        ),
      ),
    );
  }
}
