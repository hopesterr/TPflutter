# Rendu TP Flutter / fil rouge

## Description du projet

Ce projet est un mini-jeu de type "clicker" développé avec Flutter. L'application permet aux joueurs de :
- Cliquer manuellement pour gagner des points
- Acheter des upgrades qui génèrent automatiquement des points
- Gérer leur profil (pseudo)
- Sauvegarder leur progression localement

L'application est composée de deux pages principales :
1. **Page Options/Profil** : Configuration du pseudo, achat d'upgrades, paramètres et reset
2. **Page Jeu** : Interface de jeu avec bouton de clic et affichage des upgrades actives

## État d'avancement

### Fonctionnalités implémentées ✅

- ✅ Architecture du projet avec séparation claire des responsabilités
- ✅ Modèles de données (PlayerProfile, GameState, Upgrade)
- ✅ State management avec Riverpod (providers/notifiers)
- ✅ Router avec go_router (navigation entre les 2 pages)
- ✅ Page Options/Profil complète :
  - Formulaire de modification du pseudo avec validation
  - Affichage du score et statistiques
  - Liste des upgrades avec système d'achat
  - Switch pour activer/désactiver les sons (placeholder)
  - Bouton de reset avec confirmation
- ✅ Page Jeu complète :
  - Bouton de clic manuel fonctionnel
  - Affichage du score en temps réel
  - Auto-clicker fonctionnel avec timer
  - Liste des upgrades actives
- ✅ Persistance locale avec shared_preferences :
  - Sauvegarde du profil (pseudo, date de création)
  - Sauvegarde de l'état du jeu (score, clics, upgrades)
  - Chargement au démarrage
  - Reset complet
- ✅ Widgets réutilisables (UpgradeCard, ScoreHeader)
- ✅ UI cohérente avec Material Design
- ✅ Gestion d'erreurs et états de chargement

### Points techniques

- **Router** : go_router avec navigation via BottomNavigationBar
- **State Management** : flutter_riverpod avec StateNotifier pour les providers
- **Persistance** : shared_preferences pour sauvegarder les données JSON
- **Architecture** : Feature-based avec séparation models/data/providers/ui

## Instructions de run

### Prérequis

- Flutter SDK >= 3.0.0 installé
- Dart >= 3.0.0
- Un émulateur/device Android/iOS configuré ou Chrome pour le web

### Installation

1. Cloner le projet (ou extraire l'archive)
2. Ouvrir un terminal dans le dossier `clicker_tp_fil_rouge`
3. Installer les dépendances :
   ```bash
   flutter pub get
   ```
4. Vérifier que tout est OK :
   ```bash
   flutter doctor
   ```

### Lancement

Pour lancer l'application en mode développement :

```bash
flutter run
```

Ou pour une plateforme spécifique :
```bash
flutter run -d chrome        # Pour le web
flutter run -d android       # Pour Android
flutter run -d ios           # Pour iOS
```

### Tests rapides

1. **Page Jeu** :
   - Cliquer sur le bouton "CLICK" plusieurs fois
   - Vérifier que le score s'incrémente en temps réel
   - Vérifier que les "Clics manuels" augmentent

2. **Page Options** :
   - Entrer un nouveau pseudo (min 3 caractères) et valider
   - Vérifier que le pseudo s'affiche correctement
   - Atteindre un score de 10+ pour débloquer la première upgrade
   - Acheter une upgrade et vérifier qu'elle apparaît dans "Upgrades actives" sur la page Jeu
   - Vérifier que l'auto-clicker génère des points automatiquement

3. **Persistance** :
   - Fermer complètement l'application
   - Rouvrir l'application
   - Vérifier que le pseudo, le score et les upgrades sont conservés

4. **Reset** :
   - Aller dans Options
   - Cliquer sur "Reset progression"
   - Confirmer dans la dialog
   - Vérifier que tout est réinitialisé

## Lien vers le repository

[URL du repository Git - à compléter]

## Choix techniques

- **Flutter** : Framework cross-platform pour le développement mobile
- **go_router** : Solution de routage déclarative et type-safe
- **flutter_riverpod** : State management moderne et performant avec providers
- **shared_preferences** : Solution simple et efficace pour la persistance locale
- **Material Design 3** : Design system moderne et cohérent

## Structure du projet

```
lib/
  main.dart
  app/
    router.dart          # Configuration du router
    theme.dart           # Thème de l'application
  features/
    clicker/
      models/            # Modèles de données
        upgrade.dart
        player_profile.dart
        game_state.dart
      data/              # Couche de données
        local_storage.dart
      providers/         # Providers Riverpod
        profile_provider.dart
        game_provider.dart
      ui/
        pages/           # Pages de l'application
          settings_page.dart
          game_page.dart
        widgets/         # Widgets réutilisables
          upgrade_card.dart
          score_header.dart
```

## Notes

- L'auto-clicker fonctionne avec un timer qui s'exécute toutes les secondes
- Les upgrades peuvent être achetées plusieurs fois (ownedCount)
- Le score requis pour débloquer une upgrade est différent du coût d'achat
- La persistance sauvegarde automatiquement à chaque action importante
- Le reset efface complètement les données sauvegardées
