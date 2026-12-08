# Firebase Setup Guide

Ce guide explique comment configurer Firebase dans ce projet Flutter.

## Prérequis

- Flutter SDK installé (version ^3.13.5)
- Compte Firebase (gratuit)
- Android Studio ou VS Code

## Étapes d'installation

### 1. Installation des dépendances Flutter

```bash
flutter pub get
```

### 2. Configuration Firebase Console

1. Allez sur [Firebase Console](https://console.firebase.google.com/)
2. Créez un nouveau projet ou utilisez un projet existant
3. Activez **Authentication** > **Sign-in method** > **Email/Password**

### 3. Configuration Android

#### a. Télécharger google-services.json
1. Dans Firebase Console, allez dans Project Settings
2. Cliquez sur l'icône Android
3. Enregistrez votre application avec le package name: `com.example.flutter_smart_application`
4. Téléchargez le fichier `google-services.json`
5. Placez-le dans: `android/app/google-services.json`

#### b. Configuration Gradle (déjà fait dans ce projet)
Les fichiers suivants sont déjà configurés:
- `android/settings.gradle.kts` - Plugin Google Services
- `android/app/build.gradle.kts` - Application du plugin

### 4. Génération de firebase_options.dart

Utilisez FlutterFire CLI pour générer automatiquement la configuration:

```bash
# Installer FlutterFire CLI
dart pub global activate flutterfire_cli

# Configurer Firebase
flutterfire configure
```

Cette commande va:
- Lister vos projets Firebase
- Sélectionner les plateformes (Android, iOS, Web, macOS)
- Générer automatiquement `lib/firebase_options.dart`

### 5. Vérification des permissions

Le fichier `AndroidManifest.xml` doit contenir:
```xml
<uses-permission android:name="android.permission.INTERNET" />
```
✅ Déjà ajouté dans ce projet

## Structure Firebase du projet

```
lib/
├── main.dart                    # Initialisation Firebase
├── firebase_options.dart        # Configuration auto-générée (à créer)
├── auth_error.dart             # Gestion des erreurs
└── Screens/
    ├── login.page.dart         # Page de connexion
    ├── register.page.dart      # Page d'inscription
    └── home.page.dart          # Page d'accueil

android/
├── app/
│   ├── google-services.json    # Configuration Android (à ajouter)
│   └── build.gradle.kts        # Configuration Gradle
└── settings.gradle.kts         # Plugin Google Services
```

## Fichiers à ne pas commit

Les fichiers suivants sont exclus du dépôt Git (.gitignore):
- `android/app/google-services.json` - Contient vos clés API
- `lib/firebase_options.dart` - Contient vos identifiants Firebase
- `firebase.json` - Configuration Firebase

**Important**: Ne partagez jamais ces fichiers publiquement !

## Tester l'application

```bash
# Lancer sur émulateur/appareil Android
flutter run

# Ou pour une version release
flutter run --release
```

## Fonctionnalités disponibles

- ✅ Inscription avec email/mot de passe
- ✅ Connexion avec email/mot de passe
- ✅ Déconnexion
- ✅ Validation des formulaires
- ✅ Gestion des erreurs Firebase
- ✅ Navigation automatique basée sur l'état d'authentification

## Dépannage

### Erreur: google-services.json manquant
**Solution**: Téléchargez le fichier depuis Firebase Console et placez-le dans `android/app/`

### Erreur: firebase_options.dart manquant
**Solution**: Exécutez `flutterfire configure`

### Erreur: SHA-1 certificate fingerprint
**Solution**: 
```bash
# Obtenir SHA-1
cd android
./gradlew signingReport

# Ajoutez le SHA-1 dans Firebase Console > Project Settings > Your apps
```

### Erreur de build Gradle
**Solution**: Assurez-vous d'avoir:
- Android SDK 31 ou supérieur
- Gradle 8.x
- Java 17

## Support

Pour toute question ou problème:
1. Consultez la [documentation Flutter Firebase](https://firebase.flutter.dev/)
2. Vérifiez les [issues GitHub](https://github.com/ELKHALAbdessamad/flutter-Firebase-/issues)

## Auteur

**Abdessamad ELKHAL**
