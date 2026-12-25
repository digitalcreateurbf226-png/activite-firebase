import 'package:flutter/material.dart';

import '../modele/redacteur.dart';
import '../services/database_manager.dart';

class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({super.key});

  @override
  State<RedacteurInterface> createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final DatabaseManager _database = DatabaseManager();

  Future<void> _afficherFormulaire({Redacteur? redacteur}) async {
    final resultat = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return _FormulaireRedacteur(
          redacteur: redacteur,
          onEnregistrer: (nouveauRedacteur) async {
            if (redacteur == null) {
              await _database.ajouterRedacteur(nouveauRedacteur);
            } else {
              await _database.modifierRedacteur(nouveauRedacteur);
            }
          },
        );
      },
    );

    if (!mounted) return;

    if (resultat == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            redacteur == null
                ? 'Rédacteur ajouté avec succès'
                : 'Rédacteur modifié avec succès',
          ),
        ),
      );
    }
  }

  Future<void> _supprimerRedacteur(Redacteur redacteur) async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Confirmer la suppression'),
          content: Text(
            'Voulez-vous vraiment supprimer '
            '${redacteur.prenom} ${redacteur.nom} ?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (confirmation != true) return;

    try {
      await _database.supprimerRedacteur(redacteur.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rédacteur supprimé avec succès')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Erreur : $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<List<Redacteur>>(
        stream: _database.obtenirRedacteurs(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final redacteurs = snapshot.data ?? [];

          if (redacteurs.isEmpty) {
            return const Center(child: Text('Aucun rédacteur enregistré.'));
          }

          return ListView.builder(
            itemCount: redacteurs.length,
            itemBuilder: (context, index) {
              final redacteur = redacteurs[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text('${redacteur.prenom} ${redacteur.nom}'),
                  subtitle: Text(redacteur.email),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () {
                          _afficherFormulaire(redacteur: redacteur);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          _supprimerRedacteur(redacteur);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _afficherFormulaire(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _FormulaireRedacteur extends StatefulWidget {
  final Redacteur? redacteur;
  final Future<void> Function(Redacteur redacteur) onEnregistrer;

  const _FormulaireRedacteur({
    required this.redacteur,
    required this.onEnregistrer,
  });

  @override
  State<_FormulaireRedacteur> createState() => _FormulaireRedacteurState();
}

class _FormulaireRedacteurState extends State<_FormulaireRedacteur> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nomController;
  late final TextEditingController _prenomController;
  late final TextEditingController _emailController;

  bool _enregistrementEnCours = false;
  String? _erreur;

  @override
  void initState() {
    super.initState();

    _nomController = TextEditingController(text: widget.redacteur?.nom ?? '');

    _prenomController = TextEditingController(
      text: widget.redacteur?.prenom ?? '',
    );

    _emailController = TextEditingController(
      text: widget.redacteur?.email ?? '',
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _enregistrer() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _enregistrementEnCours = true;
      _erreur = null;
    });

    final nouveauRedacteur = Redacteur(
      id: widget.redacteur?.id ?? '',
      nom: _nomController.text.trim(),
      prenom: _prenomController.text.trim(),
      email: _emailController.text.trim(),
    );

    try {
      await widget.onEnregistrer(nouveauRedacteur);

      if (!mounted) return;

      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _enregistrementEnCours = false;
        _erreur = 'Erreur lors de l’enregistrement : $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.redacteur == null
            ? 'Ajouter un rédacteur'
            : 'Modifier un rédacteur',
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nomController,
                enabled: !_enregistrementEnCours,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir le nom';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prenomController,
                enabled: !_enregistrementEnCours,
                decoration: const InputDecoration(
                  labelText: 'Prénom',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir le prénom';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                enabled: !_enregistrementEnCours,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Adresse e-mail',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      !value.contains('@') ||
                      !value.contains('.')) {
                    return 'Veuillez saisir un e-mail valide';
                  }
                  return null;
                },
              ),
              if (_erreur != null) ...[
                const SizedBox(height: 12),
                Text(_erreur!, style: const TextStyle(color: Colors.red)),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _enregistrementEnCours
              ? null
              : () => Navigator.of(context).pop(false),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: _enregistrementEnCours ? null : _enregistrer,
          child: _enregistrementEnCours
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Enregistrer'),
        ),
      ],
    );
  }
}
