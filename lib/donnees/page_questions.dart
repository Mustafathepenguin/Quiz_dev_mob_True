import '../modele/page_question.dart';

final List<Question> questions = [
  Question(
    texte: 'Dans quel dossier met-on le code Dart ?',
    choix: ['android', 'lib', 'test'],
    bonneReponse: 1,
  ),
  Question(
    texte: 'Quel fichier contient les dépendances du projet ?',
    choix: ['pubspec.yaml', 'main.dart', 'README.md'],
    bonneReponse: 0,
  ),
  Question(
    texte: 'Quelle fonction lance une application Flutter ?',
    choix: ['build', 'initState', 'runApp'],
    bonneReponse: 2,
  ),
  Question(
    texte: "Quel widget utiliser quand l'écran doit changer ?",
    choix: ['StatelessWidget', 'StatefulWidget', 'Text'],
    bonneReponse: 1,
  ),
  Question(
    texte: "Quelle méthode met à jour l'affichage ?",
    choix: ['setState', 'print', 'main'],
    bonneReponse: 0,
  ),
  Question(
    texte: 'Quelle méthode est appelée une seule fois au début ?',
    choix: ['build', 'setState', 'initState'],
    bonneReponse: 2,
  ),
  Question(
    texte: "Quel widget donne la structure d'une page ?",
    choix: ['Center', 'Scaffold', 'Row'],
    bonneReponse: 1,
  ),
  Question(
    texte: 'Quel widget affiche un menu latéral ?',
    choix: ['Drawer', 'AppBar', 'ListTile'],
    bonneReponse: 0,
  ),
  Question(
    texte: 'Quel widget construit une liste élément par élément ?',
    choix: ['Column', 'Center', 'ListView.builder'],
    bonneReponse: 2,
  ),
  Question(
    texte: 'Quelle fonction transforme un texte JSON en objet Dart ?',
    choix: ['Uri.parse', 'jsonDecode', 'debugPrint'],
    bonneReponse: 1,
  ),
];
