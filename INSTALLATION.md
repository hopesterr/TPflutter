# Instructions d'installation

## Si Flutter n'est pas encore installé

1. Téléchargez Flutter depuis https://flutter.dev/docs/get-started/install
2. Extrayez Flutter dans un dossier (ex: `C:\src\flutter`)
3. Ajoutez Flutter au PATH :
   - Windows : Ajoutez `C:\src\flutter\bin` à votre variable d'environnement PATH
   - Ou utilisez PowerShell en tant qu'administrateur :
     ```powershell
     [Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\src\flutter\bin", "User")
     ```
4. Redémarrez votre terminal
5. Vérifiez l'installation :
   ```bash
   flutter doctor
   ```

## Initialisation du projet

Une fois Flutter installé, dans le dossier `clicker_tp_fil_rouge` :

```bash
# Générer les fichiers de configuration Android/iOS/Web
flutter create .

# Installer les dépendances
flutter pub get

# Vérifier que tout fonctionne
flutter analyze

# Lancer l'application
flutter run
```

## Note

Si vous avez déjà les fichiers Android/iOS générés, vous pouvez directement exécuter `flutter pub get` puis `flutter run`.
