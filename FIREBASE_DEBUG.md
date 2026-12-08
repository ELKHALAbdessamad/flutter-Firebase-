# Firebase Login Debug Guide

## Problème : Le login Firebase ne fonctionne pas

### ✅ Vérifications effectuées

1. **Fichiers de configuration présents :**
   - ✅ `lib/firebase_options.dart` - Existe
   - ✅ `android/app/google-services.json` - Existe
   - ✅ Projet Firebase ID: `appquizstore`

2. **Code de login :**
   - ✅ `FirebaseAuth.instance.signInWithEmailAndPassword()` présent
   - ✅ Gestion des erreurs avec `FirebaseAuthException`
   - ✅ Messages d'erreur traduits dans `auth_error.dart`

3. **Dépendances :**
   - ✅ `firebase_core: ^5.2.0`
   - ✅ `firebase_auth: ^7.1.0`

## 🔍 Causes possibles

### 1. Email/Password non activé dans Firebase Console
**Solution :**
1. Allez sur https://console.firebase.google.com
2. Sélectionnez le projet `appquizstore`
3. Allez dans **Authentication** > **Sign-in method**
4. Activez **Email/Password**

### 2. Aucun utilisateur créé
**Solution :**
- Utilisez d'abord la page **Register** pour créer un compte
- Puis essayez de vous connecter avec ce compte

### 3. Firebase pas initialisé
**Vérification :**
Le code dans `main.dart` initialise Firebase :
```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform
);
```

### 4. Erreur réseau
**Vérification :**
- Vérifiez votre connexion Internet
- Vérifiez que l'app a la permission Internet dans `AndroidManifest.xml`

### 5. Clés API invalides
**Vérification :**
- Le `google-services.json` doit correspondre au projet Firebase
- Téléchargez à nouveau le fichier depuis Firebase Console si nécessaire

## 🧪 Tests à effectuer

### Test 1: Créer un compte
```
1. Allez sur la page Register
2. Entrez un email : test@example.com
3. Entrez un mot de passe : test123456
4. Cliquez sur Register
5. Vérifiez le message de succès/erreur
```

### Test 2: Se connecter
```
1. Allez sur la page Login
2. Entrez le même email : test@example.com
3. Entrez le même mot de passe : test123456
4. Cliquez sur Login
5. Vérifiez le message de succès/erreur
```

### Test 3: Vérifier les logs
```bash
# Lancez l'app avec les logs
flutter run

# Observez les logs pour voir les erreurs Firebase
```

## 🔧 Solutions rapides

### Solution 1: Réinitialiser Firebase
```bash
# Reconfigurer Firebase
flutterfire configure

# Accepter d'écraser les fichiers existants
# Sélectionner le projet: appquizstore
# Sélectionner les plateformes: Android, Web
```

### Solution 2: Nettoyer et rebuilder
```bash
flutter clean
flutter pub get
flutter run
```

### Solution 3: Vérifier Firebase Console
1. Ouvrez Firebase Console
2. Allez dans Authentication
3. Vérifiez que Email/Password est activé
4. Vérifiez qu'il n'y a pas d'erreurs dans la configuration

### Solution 4: Ajouter des logs de debug
Modifiez `lib/Screens/login.page.dart` :

```dart
Future<void> _submit() async {
  if (_submitting || !_formKey.currentState!.validate()) return;

  print('DEBUG: Tentative de connexion...');
  setState(() => _submitting = true);
  try {
    print('DEBUG: Email: ${emailController.text.trim()}');
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
    print('DEBUG: Connexion réussie!');
  } on FirebaseAuthException catch (error) {
    print('DEBUG: Erreur Firebase: ${error.code} - ${error.message}');
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(authErrorMessage(error.code))),
    );
  } catch (e) {
    print('DEBUG: Erreur générale: $e');
  } finally {
    if (mounted) setState(() => _submitting = false);
  }
}
```

## ⚠️ Erreurs courantes

| Code d'erreur | Signification | Solution |
|---------------|--------------|----------|
| `invalid-email` | Email invalide | Vérifiez le format de l'email |
| `user-not-found` | Utilisateur inexistant | Créez d'abord un compte |
| `wrong-password` | Mot de passe incorrect | Vérifiez le mot de passe |
| `invalid-credential` | Identifiants invalides | Email ou mot de passe incorrect |
| `network-request-failed` | Pas de connexion | Vérifiez Internet |
| `too-many-requests` | Trop de tentatives | Attendez quelques minutes |

## 📱 Vérification étape par étape

### Étape 1: Vérifier Firebase Console
```
☐ Projet Firebase créé
☐ Application Android ajoutée
☐ google-services.json téléchargé
☐ Email/Password activé dans Authentication
```

### Étape 2: Vérifier les fichiers
```
☐ android/app/google-services.json présent
☐ lib/firebase_options.dart présent
☐ pubspec.yaml contient firebase_core et firebase_auth
```

### Étape 3: Vérifier le code
```
☐ Firebase.initializeApp() dans main()
☐ FirebaseAuth.instance.signInWithEmailAndPassword() dans login
☐ Gestion des erreurs FirebaseAuthException
```

### Étape 4: Tester
```
☐ Créer un compte avec Register
☐ Se connecter avec Login
☐ Vérifier les logs
```

## 🆘 Besoin d'aide supplémentaire ?

Si le problème persiste, fournissez :
1. Le message d'erreur exact affiché
2. Les logs de la console Flutter
3. Une capture d'écran de Firebase Console > Authentication
4. Les étapes exactes pour reproduire le problème

---

**Mise à jour**: 8 décembre 2024
