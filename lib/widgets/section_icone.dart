import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String description;

  const SectionIcone({
    super.key,
    required this.icone,
    required this.titre,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icone, color: Colors.blue, size: 32),
      title: Text(titre, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(description),
    );
  }
}
