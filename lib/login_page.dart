// E1 : écran de connexion
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_page.dart';

// StatefulWidget, car la page lit le texte de ses champs
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Les contrôleurs servent à lire le texte des champs
  final nomController = TextEditingController();
  final motDePasseController = TextEditingController();

  // Appelée quand on appuie sur "Se connecter"
  void seConnecter() async {
    // Si un champ est vide : on affiche un message et on s'arrête
    if (nomController.text.isEmpty || motDePasseController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Remplissez tous les champs')),
      );
      return;
    }

    // E6 : on mémorise la connexion et le nom
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('connecte', true);
    await prefs.setString('nom', nomController.text);

    // On vérifie que la page est toujours affichée après le "await"
    if (!mounted) return;

    // On remplace la page de connexion par l'accueil (pas de retour possible)
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connexion')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            // Le logo : une image locale déclarée dans pubspec.yaml
            Image.asset('assets/logo.png', height: 100),
            const SizedBox(height: 16),
            const Text(
              'Ma Boutique',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Connectez-vous pour continuer',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            // Champ du nom d'utilisateur
            TextField(
              controller: nomController,
              decoration: const InputDecoration(
                labelText: 'Nom d’utilisateur',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            // Champ du mot de passe, texte caché
            TextField(
              controller: motDePasseController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Mot de passe',
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: seConnecter,
              child: const Text('Se connecter'),
            ),
          ],
        ),
      ),
    );
  }
}
