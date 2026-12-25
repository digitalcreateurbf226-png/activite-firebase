import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:activite_firebase/widgets/section_titre.dart';

void main() {
  testWidgets('Le titre d’une section Magazine Infos s’affiche correctement', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: SectionTitre(titre: 'Présentation')),
      ),
    );

    expect(find.text('Présentation'), findsOneWidget);
  });
}
