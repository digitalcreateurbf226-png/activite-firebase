class Redacteur {
  final String id;
  final String nom;
  final String prenom;
  final String email;

  Redacteur({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
  });

  factory Redacteur.fromMap(Map<String, dynamic> data, String documentId) {
    return Redacteur(
      id: documentId,
      nom: data['nom'] ?? '',
      prenom: data['prenom'] ?? '',
      email: data['email'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'nom': nom, 'prenom': prenom, 'email': email};
  }
}
