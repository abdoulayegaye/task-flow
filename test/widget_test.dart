import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/features/auth/screens/login_screen.dart';

void main() {
  group('LoginScreen', () {
    Widget buildSubject() => const ProviderScope(
          child: MaterialApp(home: LoginScreen()),
        );

    testWidgets('affiche le titre et le formulaire', (tester) async {
      await tester.pumpWidget(buildSubject());

      expect(find.text('TaskFlow'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.text('Se connecter'), findsOneWidget);
    });

    testWidgets('valide les champs vides', (tester) async {
      await tester.pumpWidget(buildSubject());

      await tester.tap(find.text('Se connecter'));
      await tester.pump();

      expect(find.text('Email requis'), findsOneWidget);
      expect(find.text('Mot de passe requis'), findsOneWidget);
    });

    testWidgets('valide un email invalide', (tester) async {
      await tester.pumpWidget(buildSubject());

      await tester.enterText(
          find.byType(TextFormField).first, 'pasUnemail');
      await tester.tap(find.text('Se connecter'));
      await tester.pump();

      expect(find.text('Email invalide'), findsOneWidget);
    });

    testWidgets('valide un mot de passe trop court', (tester) async {
      await tester.pumpWidget(buildSubject());

      await tester.enterText(
          find.byType(TextFormField).last, '123');
      await tester.tap(find.text('Se connecter'));
      await tester.pump();

      expect(find.text('Minimum 6 caractères'), findsOneWidget);
    });
  });
}
