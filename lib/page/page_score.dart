import 'package:flutter/material.dart';
import 'package:quiz_dev_mob/donnees/page_questions.dart';

class PageScore extends StatelessWidget {
  final int score;
  final List<int> reponse;
  // le choix de l'utilisateu pour chaque question

  const PageScore({super.key, required this.score, required this.reponse,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Résultat"
        ),
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyActions: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          spacing: 20,
          children: [
            // Le score
            Text(
              "Votre score : $score / ${reponse.length}",
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold
              ),
              textAlign: TextAlign.center,
            ),
            //Une case par question si juste vert sinon rouge
            for(int i = 0; i < reponse.length; i++)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: reponse[i] == questions[i].bonneReponse
                ?Colors.green.shade900:Colors.red.shade900,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text(
                    "${i + 1}. ${questions[i].texte}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Bonne reponse : ${questions[i].choix[questions[i].bonneReponse]}",
                    style: const TextStyle(
                      color: Colors.white,

                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: (){
                debugPrint("Retour à l'accueil");
                Navigator.popUntil(
                  context, (route) => route.isFirst);
              }, 
              child: const Text(
                "Retoure à l'accueil"
              ),
              ),

          ],
        ),
      ),
    );
  }
}