# Clicker TP Fil Rouge

Mini-jeu Clicker développé avec Flutter pour le TP fil rouge.

## Description

Application de type "clicker game" avec :
- **Page Options/Profil** : Configuration du pseudo, gestion des upgrades, paramètres
- **Page Jeu** : Mécanique de clic manuel et auto-clickers avec système d'upgrades

## Fonctionnalités

- ✅ Gestion de profil utilisateur (pseudo)
- ✅ Système de score avec clics manuels
- ✅ Auto-clickers avec upgrades débloquables
- ✅ Persistance locale des données (profil, score, upgrades)
- ✅ Navigation entre pages avec go_router
- ✅ State management avec Riverpod

## Choix techniques

- **Framework** : Flutter (Dart >= 3.0)
- **Router** : go_router ^13.0.0
- **State Management** : flutter_riverpod ^2.4.9
- **Persistance** : shared_preferences ^2.2.2

## Installation

1. Assurez-vous d'avoir Flutter installé (SDK >= 3.0.0)
2. Clonez le projet
3. Installez les dépendances :
   ```bash
   flutter pub get
   ```
4. Lancez l'application :
   ```bash
   flutter run
   ```

## Structure du projet

```
lib/
  main.dart
  app/
    router.dart
    theme.dart
  features/
    clicker/
      models/
        upgrade.dart
        player_profile.dart
        game_state.dart
      data/
        local_storage.dart
      providers/
        profile_provider.dart
        game_provider.dart
      ui/
        pages/
          settings_page.dart
          game_page.dart
        widgets/
          upgrade_card.dart
          score_header.dart
```

## État d'avancement

- ✅ Architecture du projet
- ✅ Modèles de données
- ✅ Providers Riverpod
- ✅ Persistance locale
- ✅ Page Options/Profil
- ✅ Page Jeu
- ✅ Router et navigation
- ✅ Auto-clicker fonctionnel
- ✅ Système d'upgrades

## Tests rapides

1. **Page Settings** : Entrer un pseudo (min 3 caractères), vérifier l'affichage
2. **Page Jeu** : Cliquer sur le bouton "CLICK", vérifier l'incrémentation du score
3. **Upgrades** : Atteindre le score requis, acheter une upgrade, vérifier l'auto-click
4. **Persistance** : Fermer et rouvrir l'app, vérifier que les données sont conservées
5. **Reset** : Utiliser le bouton reset, vérifier que tout est réinitialisé
