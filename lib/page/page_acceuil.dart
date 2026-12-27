import 'package:flutter/material.dart';

import '../donnees/page_questions.dart';
import 'page_ajout.dart';
import 'page_cours.dart';
import 'page_question.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  void ouvrir(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz DevMobile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Bienvenue ! Choisis un niveau pour tester tes connaissances. '
                'La page Cours contient les vidéos pour réviser, et la gestion '
                'des questions permet d’en ajouter au quiz.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Choisis un niveau',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          ElevatedButton(
            onPressed: () =>
                ouvrir(context, PageQuestion(liste: questions.sublist(0, 3))),
            child: const Text('Niveau 1'),
          ),
          ElevatedButton(
            onPressed: () =>
                ouvrir(context, PageQuestion(liste: questions.sublist(3, 6))),
            child: const Text('Niveau 2'),
          ),
          for (int numero = 3; numero <= 8; numero++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text('Niveau $numero indisponible'),
            ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => ouvrir(context, const PageCours()),
            child: const Text('Cours'),
          ),
          ElevatedButton(
            onPressed: () => ouvrir(context, const PageAjout()),
            child: const Text('Gérer les questions'),
          ),
        ],
      ),
    );
  }
}
