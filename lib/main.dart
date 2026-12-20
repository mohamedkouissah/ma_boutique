// E6 : lancement de l'application et lecture de la mémoire
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_page.dart';
import 'login_page.dart';

// main est "async" car on attend la lecture de la mémoire
void main() async {
  // Obligatoire avant d'utiliser shared_preferences dans main()
  WidgetsFlutterBinding.ensureInitialized();

  // On ouvre la mémoire de l'application
  final prefs = await SharedPreferences.getInstance();

  // On lit la clé 'connecte' (false si elle n'existe pas encore)
  final bool connecte = prefs.getBool('connecte') ?? false;

  runApp(MyApp(connecte: connecte));
}

class MyApp extends StatelessWidget {
  // Vrai si l'utilisateur s'est déjà connecté
  final bool connecte;

  const MyApp({super.key, required this.connecte});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Boutique',
      debugShowCheckedModeBanner: false, // enlève la bande "DEBUG"
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF8BC34A), // vert de la maquette
        ),
      ),
      // Connecté ? -> accueil, sinon -> connexion
      home: connecte ? const HomePage() : const LoginPage(),
    );
  }
}
