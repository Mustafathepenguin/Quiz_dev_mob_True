import 'package:flutter/material.dart';

import 'page_ajout.dart';
import 'page_question.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz DevMobile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school, size: 80),
            const SizedBox(height: 16),
            const Text('Fais le point sur ton cours !'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PageQuestion()),
                );
              },
              child: const Text('Commencer le quiz'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PageAjout()),
                );
              },
              child: const Text('Gérer les questions'),
            ),
          ],
        ),
      ),
    );
  }
}
