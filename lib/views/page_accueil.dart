import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/section_titre.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  final RedacteurController _controller;

  PageAccueil({super.key}) : _controller = RedacteurController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.newspaper, size: 50, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Magazine Infos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Gestion des rédacteurs',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un rédacteur'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AjoutRedacteurPage(controller: _controller),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Liste des rédacteurs'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        RedacteurInfoPage(controller: _controller),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/magazine_infos.png',
                width: double.infinity,
                height: 280,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'Bienvenue sur Magazine Infos',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 20),

            const SectionTitre(titre: 'Présentation'),

            const SectionTexte(
              texte:
                  'Magazine Infos est une application de gestion des rédacteurs. '
                  'Elle permet d’ajouter, de consulter, de modifier et de supprimer '
                  'les informations des rédacteurs grâce à Firebase Cloud Firestore.',
            ),

            const SectionTitre(titre: 'Nos fonctionnalités'),

            const SectionIcone(
              icone: Icons.person_add,
              titre: 'Ajouter un rédacteur',
              description: 'Enregistrer un nouveau rédacteur.',
            ),

            const SectionService(
              icone: Icons.cloud_sync,
              titre: 'Synchronisation en temps réel',
              description:
                  'Les données sont enregistrées dans Firebase Firestore.',
            ),

            const SectionService(
              icone: Icons.edit,
              titre: 'Modifier les informations',
              description:
                  'Mettre à jour le nom et la spécialité des rédacteurs.',
            ),

            const SectionService(
              icone: Icons.delete,
              titre: 'Supprimer un rédacteur',
              description: 'Supprimer un rédacteur après confirmation.',
            ),
          ],
        ),
      ),
    );
  }
}
