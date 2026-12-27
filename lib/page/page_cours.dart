import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const _videos = [
  'yUiAc0En_oI',
  'c3xHvyJGxjM',
  'MdXEmvap1M0',
  'DCUQqIWLCp8',
  'PYv7CyrefPU',
  'MpCaEZ_3yxY',
  'zNfnNeEGWRA',
  'nLTJv8Oo8qU',
];

class PageCours extends StatelessWidget {
  const PageCours({super.key});

  Future<void> _ouvrirVideo(BuildContext context, String code) async {
    final opened = await launchUrl(
      Uri.https('youtu.be', code),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Impossible d'ouvrir la vidéo.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cours')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Retrouve ici les vidéos du cours pour réviser chaque partie.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < _videos.length; i++)
            Card(
              child: ListTile(
                leading: const Icon(Icons.play_circle, color: Colors.red),
                title: Text('Partie ${i + 1}'),
                subtitle: const Text('Appuie pour regarder la vidéo'),
                onTap: () => _ouvrirVideo(context, _videos[i]),
              ),
            ),
        ],
      ),
    );
  }
}
