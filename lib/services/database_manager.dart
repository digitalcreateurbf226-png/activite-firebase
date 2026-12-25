import 'package:cloud_firestore/cloud_firestore.dart';

import '../modele/redacteur.dart';

class DatabaseManager {
  final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseFirestore.instance.collection('redacteurs');

  Future<void> ajouterRedacteur(Redacteur redacteur) async {
    await _collection.add(redacteur.toMap());
  }

  Stream<List<Redacteur>> obtenirRedacteurs() {
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Redacteur.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Future<void> modifierRedacteur(Redacteur redacteur) async {
    await _collection.doc(redacteur.id).update(redacteur.toMap());
  }

  Future<void> supprimerRedacteur(String id) async {
    await _collection.doc(id).delete();
  }
}
