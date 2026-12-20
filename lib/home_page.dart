// E2 : page d'accueil
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'my_drawer.dart';
import 'produits_page.dart';

// StatefulWidget, car le nom est lu dans la mémoire puis affiché
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String nom = '';

  // initState est appelée une seule fois, à l'ouverture de la page
  @override
  void initState() {
    super.initState();
    lireNom();
  }

  // E6 : on lit le nom gardé en mémoire
  void lireNom() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nom = prefs.getString('nom') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma Boutique')),
      // Le tiroir (menu de gauche)
      drawer: const MyDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/logo.png', height: 100),
            const SizedBox(height: 20),
            Text(
              'Bonjour, $nom !',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Découvrez nos produits',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            // Bouton avec une couleur choisie grâce à "style"
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                // Ouvre la liste des produits
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProduitsPage()),
                );
              },
              child: const Text('Voir les produits'),
            ),
          ],
        ),
      ),
    );
  }
}
