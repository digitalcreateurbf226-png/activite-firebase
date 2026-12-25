import 'package:cloud_firestore/cloud_firestore.dart';

class RedacteurController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('redacteurs');

  Stream<QuerySnapshot<Map<String, dynamic>>> get redacteursStream {
    return _collection.snapshots();
  }

  Future<void> ajouterRedacteur(String nom, String specialite) async {
    await _collection.add({'nom': nom.trim(), 'specialite': specialite.trim()});
  }

  Future<void> modifierRedacteur(
    String id,
    String nom,
    String specialite,
  ) async {
    await _collection.doc(id).update({
      'nom': nom.trim(),
      'specialite': specialite.trim(),
    });
  }

  Future<void> supprimerRedacteur(String id) async {
    await _collection.doc(id).delete();
  }
}
