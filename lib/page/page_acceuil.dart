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
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz DevMobile')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 900
              ? 4
              : constraints.maxWidth >= 600
              ? 3
              : 2;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Apprends, révise et teste tes connaissances',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Choisis un niveau pour commencer le quiz. Consulte les cours '
                'pour réviser ou gère les questions pour en ajouter.',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              Text(
                'Choisis un niveau',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: columns,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.45,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (int numero = 1; numero <= 8; numero++)
                    if (numero <= 2)
                      ElevatedButton(
                        onPressed: () => ouvrir(
                          context,
                          PageQuestion(
                            liste: numero == 1
                                ? questions.sublist(0, 3)
                                : questions.sublist(3, 6),
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: numero == 1
                              ? theme.colorScheme.primary
                              : theme.colorScheme.tertiary,
                          foregroundColor: numero == 1
                              ? theme.colorScheme.onPrimary
                              : theme.colorScheme.onTertiary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.bar_chart, size: 30),
                            const SizedBox(height: 8),
                            Text(
                              'Niveau $numero',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text('Commencer'),
                          ],
                        ),
                      )
                    else
                      Container(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.lock_outline,
                              size: 30,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Niveau $numero',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Indisponible',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                ],
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: () => ouvrir(context, const PageCours()),
                icon: const Icon(Icons.menu_book_outlined),
                label: const Text('Cours'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => ouvrir(context, const PageAjout()),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Gérer les questions'),
              ),
            ],
          );
        },
      ),
    );
  }
}
