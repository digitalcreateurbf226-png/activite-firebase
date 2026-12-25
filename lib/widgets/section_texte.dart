import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  final String texte;

  const SectionTexte({super.key, required this.texte});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        texte,
        textAlign: TextAlign.justify,
        style: const TextStyle(fontSize: 16, height: 1.5),
      ),
    );
  }
}
