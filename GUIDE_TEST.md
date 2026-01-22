# Guide de Test - Comment tester le projet

## 📋 Prérequis

Avant de tester, assurez-vous que Flutter est installé et configuré :

```bash
flutter doctor
```

Cette commande vous indiquera ce qui est installé et ce qui manque.

## 🚀 Méthode 1 : Terminal/Commande ligne (RECOMMANDÉ pour débuter)

### Étape 1 : Ouvrir un terminal dans le dossier du projet

```bash
cd clicker_tp_fil_rouge
```

### Étape 2 : Vérifier que Flutter fonctionne

```bash
flutter --version
```

Si cette commande ne fonctionne pas, Flutter n'est pas dans votre PATH. Voir la section "Configuration Flutter" ci-dessous.

### Étape 3 : Générer les fichiers de configuration (si nécessaire)

Si vous n'avez pas encore les dossiers `android/`, `ios/`, `web/` :

```bash
flutter create .
```

### Étape 4 : Installer les dépendances

```bash
flutter pub get
```

### Étape 5 : Vérifier le code (optionnel mais recommandé)

```bash
flutter analyze
```

### Étape 6 : Voir les devices disponibles

```bash
flutter devices
```

Vous verrez quelque chose comme :
- Chrome (web)
- Windows (desktop)
- Un émulateur Android si vous en avez un
- Un device physique si connecté

### Étape 7 : Lancer l'application

**Option A : Lancer sur Chrome (le plus simple pour tester rapidement)**
```bash
flutter run -d chrome
```

**Option B : Lancer sur Windows Desktop**
```bash
flutter run -d windows
```

**Option C : Lancer sur le premier device disponible**
```bash
flutter run
```

**Option D : Lancer sur un device spécifique**
```bash
flutter run -d <device-id>
# Exemple : flutter run -d chrome
```

### Étape 8 : Tester l'application

Une fois l'app lancée, testez :

1. **Page Jeu** (page par défaut) :
   - Cliquez plusieurs fois sur le bouton "CLICK"
   - Vérifiez que le score augmente
   - Vérifiez que "Clics manuels" augmente

2. **Navigation** :
   - Cliquez sur l'icône ⚙️ (settings) dans l'AppBar ou utilisez la BottomNavigationBar
   - Vérifiez que vous arrivez sur la page Options

3. **Page Options** :
   - Entrez un nouveau pseudo (min 3 caractères) dans le champ
   - Cliquez sur "Valider"
   - Vérifiez que le pseudo s'affiche en haut

4. **Upgrades** :
   - Retournez sur la page Jeu
   - Cliquez jusqu'à atteindre au moins 10 points
   - Allez dans Options
   - Vérifiez que "Auto Clicker I" est débloqué
   - Achetez "Auto Clicker I" (coût: 10)
   - Retournez sur la page Jeu
   - Attendez quelques secondes et vérifiez que le score augmente automatiquement

5. **Persistance** :
   - Fermez complètement l'application (Ctrl+C dans le terminal)
   - Relancez avec `flutter run`
   - Vérifiez que votre pseudo et votre score sont conservés

## 🎯 Méthode 2 : Android Studio (Recommandé pour développement)

### Installation

1. Téléchargez Android Studio : https://developer.android.com/studio
2. Installez Android Studio
3. Ouvrez Android Studio
4. Installez le plugin Flutter :
   - File → Settings → Plugins
   - Recherchez "Flutter"
   - Installez le plugin Flutter (il installera aussi Dart automatiquement)
   - Redémarrez Android Studio

### Ouvrir le projet

1. Dans Android Studio : File → Open
2. Sélectionnez le dossier `clicker_tp_fil_rouge`
3. Android Studio va détecter que c'est un projet Flutter

### Configurer un émulateur (pour Android)

1. Tools → Device Manager
2. Create Device
3. Choisissez un appareil (ex: Pixel 5)
4. Téléchargez une image système (ex: API 33)
5. Finish

### Lancer l'application

1. En haut de l'écran, sélectionnez un device dans le menu déroulant
2. Cliquez sur le bouton ▶️ (Run) ou appuyez sur Shift+F10
3. L'application va se compiler et se lancer

### Avantages d'Android Studio

- ✅ Debugging intégré (breakpoints, inspecter les variables)
- ✅ Hot Reload (modifier le code et voir les changements instantanément)
- ✅ Gestion des émulateurs facile
- ✅ IntelliSense et autocomplétion avancés
- ✅ Gestion des dépendances visuelle

## 💻 Méthode 3 : VS Code (Alternative légère)

### Installation

1. Téléchargez VS Code : https://code.visualstudio.com/
2. Installez l'extension Flutter :
   - Ouvrez VS Code
   - Extensions (Ctrl+Shift+X)
   - Recherchez "Flutter"
   - Installez l'extension Flutter

### Ouvrir le projet

1. File → Open Folder
2. Sélectionnez le dossier `clicker_tp_fil_rouge`

### Lancer l'application

1. Appuyez sur F5 ou cliquez sur Run dans la barre latérale
2. Sélectionnez "Flutter" comme environnement
3. Choisissez un device
4. L'app se lance

## 🔧 Configuration Flutter (si Flutter n'est pas reconnu)

### Windows

1. Téléchargez Flutter : https://flutter.dev/docs/get-started/install/windows
2. Extrayez dans un dossier (ex: `C:\src\flutter`)
3. Ajoutez au PATH :
   - Recherchez "Variables d'environnement" dans Windows
   - Cliquez sur "Variables d'environnement"
   - Dans "Variables utilisateur", sélectionnez "Path"
   - Cliquez sur "Modifier"
   - Ajoutez : `C:\src\flutter\bin`
   - OK partout
4. Redémarrez votre terminal
5. Vérifiez : `flutter doctor`

### Alternative PowerShell (temporaire pour la session)

```powershell
$env:Path += ";C:\src\flutter\bin"
flutter doctor
```

## ✅ Checklist de test complète

- [ ] L'application se lance sans erreur
- [ ] La page Jeu s'affiche avec le bouton "CLICK"
- [ ] Cliquer sur "CLICK" incrémente le score
- [ ] La navigation vers Options fonctionne
- [ ] Le formulaire de pseudo fonctionne (validation min 3 caractères)
- [ ] Les upgrades se débloquent au bon score
- [ ] L'achat d'upgrade fonctionne
- [ ] L'auto-clicker génère des points automatiquement
- [ ] La persistance fonctionne (fermer/rouvrir l'app)
- [ ] Le reset fonctionne et réinitialise tout

## 🐛 Résolution de problèmes

### Erreur : "flutter: command not found"
→ Flutter n'est pas dans le PATH. Voir section "Configuration Flutter"

### Erreur : "No devices found"
→ Lancez un émulateur ou utilisez Chrome : `flutter run -d chrome`

### Erreur : "pub get failed"
→ Vérifiez votre connexion internet et réessayez `flutter pub get`

### Erreur de compilation
→ Vérifiez que vous avez Dart >= 3.0 : `dart --version`
→ Vérifiez les erreurs avec : `flutter analyze`

### L'app ne se met pas à jour après modification
→ Utilisez Hot Reload : appuyez sur `r` dans le terminal où l'app tourne
→ Ou Hot Restart : appuyez sur `R` (majuscule)

## 📱 Tester sur un device physique

### Android

1. Activez le mode développeur sur votre téléphone
2. Activez le débogage USB
3. Connectez votre téléphone en USB
4. Autorisez le débogage USB sur le téléphone
5. `flutter devices` devrait le détecter
6. `flutter run` lancera l'app sur votre téléphone

### iOS (Mac uniquement)

1. Connectez votre iPhone/iPad
2. Autorisez l'ordinateur sur l'appareil
3. `flutter run` devrait le détecter automatiquement

## 🎓 Commandes utiles

```bash
# Voir les devices disponibles
flutter devices

# Analyser le code
flutter analyze

# Formater le code
flutter format lib/

# Nettoyer le projet
flutter clean
flutter pub get

# Voir les logs en temps réel
flutter logs

# Build pour release (Android)
flutter build apk

# Build pour release (iOS)
flutter build ios
```

---

**Conseil** : Pour débuter rapidement, utilisez `flutter run -d chrome` dans un terminal. C'est le plus simple et le plus rapide pour tester !
