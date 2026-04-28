# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Contexte du projet

**TaskFlow** est le projet fil rouge du module *Développement Mobile avec Flutter* (Licence 3, IPP — M. GAYE Abdoulaye). C'est une application de gestion de tâches construite séance après séance sur 10 séances de 3h (30h total).

Fonctionnalités cibles : authentification, liste de tâches, CRUD local & API REST, navigation multi-écrans, thème personnalisé (dark/light).

## Feuille de route du projet

| Phase | Séances | Contenu clé |
|-------|---------|-------------|
| Phase 1 — Fondamentaux | S1–S3 | Environnement, Dart (null safety, async/await), widgets de base & layout |
| Phase 2 — Interactivité | S4–S6 | GoRouter, Provider/Riverpod, formulaires & thème |
| Phase 3 — Données | S7–S10 | sqflite, SharedPreferences, Dio (API REST), animations, build & tests |

**Évaluation intermédiaire** après S6 : version fonctionnelle avec navigation, état, formulaires et thème.  
**Évaluation finale** : soutenance 10 min (démo + questions) — code source + APK.

## Commands

```bash
# Lancer l'application
flutter run

# Build
flutter build apk           # Android
flutter build ios           # iOS

# Tests
flutter test                            # Tous les tests
flutter test test/widget_test.dart      # Un seul fichier de test

# Analyse statique
flutter analyze

# Formater le code
dart format lib/
```

## Architecture cible

Structure **feature-first** recommandée par le programme (S10) :

```
lib/
  features/
    auth/
    tasks/          # liste, détail, formulaire
  core/
    models/
    services/       # API (Dio), persistance (sqflite)
    theme/
  main.dart
```

Navigation avec **GoRouter** (S4). Gestion d'état avec **Provider ou Riverpod** / `StateNotifier` (S5).

## Stack technique à intégrer au fil des séances

- Navigation : `go_router`
- État : `provider` ou `riverpod` (+ `StateNotifier`)
- Persistance locale : `sqflite` + `path`, `shared_preferences`
- HTTP : `dio`, `json_serializable`
- Widgets avancés : `ListView.builder`, `FutureBuilder`, `StreamBuilder`, `AnimatedContainer`, `Hero`

## Dépendances actuelles

- `flutter_lints` activé via `analysis_options.yaml` (règles `flutter_lints/flutter.yaml`)
- Pas encore de dépendances tierces — le code actuel est le scaffold Flutter par défaut
