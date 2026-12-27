class Question {
  final String texte;
  final List<String> choix;
  final int bonneReponse;

  const Question({
    required this.texte,
    required this.choix,
    required this.bonneReponse,
  });
}
