import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_dev_mob/donnees/page_questions.dart';
import 'package:quiz_dev_mob/page/page_acceuil.dart';

void main() {
  testWidgets("l'accueil signale les niveaux indisponibles sans bouton", (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: PageAccueil()));

    expect(find.text('Niveau 3'), findsOneWidget);
    expect(find.text('Indisponible'), findsNWidgets(6));
    expect(
      find.byWidgetPredicate(
        (widget) => widget is ElevatedButton && widget.onPressed == null,
      ),
      findsNothing,
    );
  });

  testWidgets('le quiz affiche le score après les réponses', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: PageAccueil()));

    await tester.tap(find.text('Niveau 1'));
    await tester.pumpAndSettle();

    final niveau = questions.sublist(0, 3);
    for (final question in niveau) {
      await tester.tap(
        find.widgetWithText(
          ElevatedButton,
          question.choix[question.bonneReponse],
        ),
      );
      await tester.pumpAndSettle();
    }

    expect(
      find.text('Votre score : ${niveau.length} / ${niveau.length}'),
      findsOneWidget,
    );
    expect(find.text('Votre réponse : lib'), findsOneWidget);
  });

  testWidgets("l'accueil ouvre la gestion des questions", (tester) async {
    await tester.pumpWidget(const MaterialApp(home: PageAccueil()));

    final boutonGestion = find.text('Gérer les questions');
    await tester.scrollUntilVisible(
      boutonGestion,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(boutonGestion);
    await tester.pumpAndSettle();

    expect(find.text('Gestion des questions'), findsOneWidget);
  });

  testWidgets("l'accueil ouvre la page des cours", (tester) async {
    await tester.pumpWidget(const MaterialApp(home: PageAccueil()));

    final boutonCours = find.text('Cours');
    await tester.scrollUntilVisible(
      boutonCours,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(boutonCours);
    await tester.pumpAndSettle();

    expect(
      find.text('Retrouve ici les vidéos du cours pour réviser chaque partie.'),
      findsOneWidget,
    );
    expect(find.text('Partie 1'), findsOneWidget);
    final derniereVideo = find.text('Partie 8');
    await tester.scrollUntilVisible(
      derniereVideo,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(derniereVideo, findsOneWidget);
  });
}
