import 'package:flutter/material.dart';

import '../donnees/page_questions.dart';
import '../modele/page_question.dart';

class PageAjout extends StatefulWidget {
  const PageAjout({super.key});

  @override
  State<PageAjout> createState() => _PageAjoutState();
}

class _PageAjoutState extends State<PageAjout> {
  // Lisent ce que l'utilisateur tape
  final TextEditingController _texte = TextEditingController();
  final TextEditingController _choix1 = TextEditingController();
  final TextEditingController _choix2 = TextEditingController();
  final TextEditingController _choix3 = TextEditingController();

  int _bonneReponse = 0;
  String? _errorMessage;

  void _ajouter() {
    if (_texte.text.trim().isEmpty ||
        _choix1.text.trim().isEmpty ||
        _choix2.text.trim().isEmpty ||
        _choix3.text.trim().isEmpty) {
      setState(() {
        _errorMessage = 'Remplissez tous les champs';
      });
      return;
    }

    setState(() {
      questions.add(
        Question(
          texte: _texte.text.trim(),
          choix: [
            _choix1.text.trim(),
            _choix2.text.trim(),
            _choix3.text.trim(),
          ],
          bonneReponse: _bonneReponse,
        ),
      );
      _errorMessage = null;
      _bonneReponse = 0;
    });

    _texte.clear();
    _choix1.clear();
    _choix2.clear();
    _choix3.clear();
    debugPrint('Question ajoutée');
  }

  @override
  void dispose() {
    _texte.dispose();
    _choix1.dispose();
    _choix2.dispose();
    _choix3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestion des questions')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _texte,
            decoration: const InputDecoration(labelText: 'Question'),
          ),
          TextField(
            controller: _choix1,
            decoration: const InputDecoration(labelText: 'Choix 1'),
          ),
          TextField(
            controller: _choix2,
            decoration: const InputDecoration(labelText: 'Choix 2'),
          ),
          TextField(
            controller: _choix3,
            decoration: const InputDecoration(labelText: 'Choix 3'),
          ),
          DropdownButton<int>(
            value: _bonneReponse,
            items: const [
              DropdownMenuItem(
                value: 0,
                child: Text('Bonne réponse : choix 1'),
              ),
              DropdownMenuItem(
                value: 1,
                child: Text('Bonne réponse : choix 2'),
              ),
              DropdownMenuItem(
                value: 2,
                child: Text('Bonne réponse : choix 3'),
              ),
            ],
            onChanged: (valeur) {
              setState(() {
                _bonneReponse = valeur!;
              });
            },
          ),
          if (_errorMessage != null) Text(_errorMessage!),
          ElevatedButton(onPressed: _ajouter, child: const Text('Ajouter')),
          const Divider(),
          for (int i = 0; i < questions.length; i++)
            ListTile(
              leading: CircleAvatar(child: Text('${i + 1}')),
              title: Text(questions[i].texte),
              subtitle: Text(
                'Réponse : ${questions[i].choix[questions[i].bonneReponse]}',
              ),
            ),
        ],
      ),
    );
  }
}
