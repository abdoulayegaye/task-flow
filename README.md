# TaskFlow

Application mobile de gestion de tâches — projet fil rouge du module **Développement Mobile avec Flutter**, Licence 3, Institut Polytechnique Panafricain (IPP).

## Fonctionnalités

- Authentification (email + mot de passe, persistance de session)
- Liste de tâches avec indicateur de priorité (basse / moyenne / haute)
- Création, modification et suppression de tâches (CRUD local SQLite)
- Synchronisation depuis une API REST (Dio → JSONPlaceholder)
- Bascule dark / light mode (persisté entre sessions)
- Navigation multi-écrans : liste → détail → formulaire
- Animations : Hero sur le titre, AnimatedContainer sur le statut

## Stack technique

| Rôle | Package |
|---|---|
| Navigation | `go_router` |
| Gestion d'état | `flutter_riverpod` |
| Base de données locale | `sqflite` + `path` |
| Préférences | `shared_preferences` |
| HTTP / API REST | `dio` |

## Lancer le projet

```bash
flutter pub get
flutter run
```

**Credentials de connexion** : n'importe quel email valide et un mot de passe d'au moins 6 caractères (authentification simulée).

## Tests

```bash
flutter test                        # tous les tests
flutter test test/widget_test.dart  # widget tests LoginScreen
```

## Structure

```
lib/
  core/
    providers/    # ThemeModeNotifier (dark/light)
    router/       # GoRouter (app_router.dart)
    services/     # DatabaseService (sqflite), ApiService (Dio)
    theme/        # AppTheme (Material 3)
  features/
    auth/
      screens/    # LoginScreen
    tasks/
      models/     # Task
      providers/  # TaskNotifier (AsyncNotifier)
      screens/    # TaskListScreen, TaskDetailScreen, TaskFormScreen
      widgets/    # TaskCard
  main.dart
```
