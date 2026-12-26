import 'package:flutter/material.dart';

class PageQuestion extends StatefulWidget {
  const new({super.key});

  @override
  State<PageQuestion> createState() => _PageQuestionState();
}

class _PageQuestionState extends State<PageQuestion> {
  //Questionnaire d exemple : membre D
    final List<Map<String, dynamic>> question = [
    {
      'question': 'Quel langage utilise Flutter ?',
      'reponses': ['Java', 'Dart', 'Python'],
      'bonne': 1, // Dart (on compte à partir de 0)
    },
    {
      'question': 'Quel widget affiche du texte ?',
      'reponses': ['Text', 'Image', 'Icon'],
      'bonne': 0, // Text
    },
    {
      'question': 'Quel widget aligne les éléments verticalement ?',
      'reponses': ['Row', 'Stack', 'Column'],
      'bonne': 2, // Column
    },
    {
      'question': 'Quelle méthode met à jour l\'écran ?', // \' pour l'apostrophe
      'reponses': ['setState', 'initState', 'dispose'],
      'bonne': 0, // setState
    },
    {
      'question': 'Dans quel fichier déclare-t-on les dépendances ?',
      'reponses': ['main.dart', 'pubspec.yaml', 'README.md'],
      'bonne': 1, // pubspec.yaml
    },
  ];
  int index = 0;
  int score = 0;
  void repondre(int choix) {
    if (choix == question[index]['bonne']) score++;
    if (index < question.length - 1) {
      setState(() {
        index++;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(child: Text('Score : $score /${question.length}')),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = question[index];
    return Scaffold(
    appBar: AppBar(title: Text('Question ${index + 1}/ ${question.length}'),),
    body: Padding(padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch, //bouton large
      children: [Text(q['question'],style: TextStyle(fontSize: 22),),
      const SizedBox(height: 20),
      for (int i = 0 ; i < q['reponse'].length; i++)
      ElevatedButton(onPressed:() => repondre(i), child: Text(q['reponses'][i]),
      ),
      ],
    ),
    ),
    );
  }
}
