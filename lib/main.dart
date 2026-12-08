import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'Screens/home.page.dart';
import 'Screens/login.page.dart';
import 'Screens/register.page.dart';
import 'firebase_options.dart';

Future<void> main() async {
  print('🚀 DEBUG: Initialisation de l\'application...');
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    print('🚀 DEBUG: Initialisation de Firebase...');
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    print('✅ DEBUG: Firebase initialisé avec succès!');
    print('✅ DEBUG: Projet: ${DefaultFirebaseOptions.currentPlatform.projectId}');
  } catch (e) {
    print('❌ DEBUG: Erreur d\'initialisation Firebase: $e');
  }
  
  runApp(MyApp(authState: FirebaseAuth.instance.authStateChanges()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.authState});

  final Stream<User?> authState;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: authState,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return MaterialApp(
            builder: (_, _) => const Scaffold(
              body: Center(child: Text('Could not load your session.')),
            ),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return MaterialApp(
            builder: (_, _) => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        final signedIn = snapshot.data != null;
        final routes = <String, WidgetBuilder>{
          '/home': (_) => HomePage(email: snapshot.data?.email),
          '/login': (_) => const LoginPage(),
          '/register': (_) => const RegisterPage(),
        };

        Route<void> routeFor(String? requested) {
          final name = signedIn
              ? '/home'
              : requested == '/register'
              ? '/register'
              : '/login';
          return MaterialPageRoute<void>(
            settings: RouteSettings(name: name),
            builder: routes[name]!,
          );
        }

        return MaterialApp(
          key: ValueKey(signedIn),
          onGenerateInitialRoutes: (name) => [routeFor(name)],
          onGenerateRoute: (settings) => routeFor(settings.name),
        );
      },
    );
  }
}
