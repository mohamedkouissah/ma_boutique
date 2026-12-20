// E2 + E6 : le tiroir (menu de gauche)
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'apropos_page.dart';
import 'home_page.dart';
import 'login_page.dart';
import 'produits_page.dart';

// StatefulWidget, car le nom est lu dans la mémoire
class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  String nom = '';

  @override
  void initState() {
    super.initState();
    lireNom();
  }

  // On lit le nom de l'utilisateur dans la mémoire
  void lireNom() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nom = prefs.getString('nom') ?? '';
    });
  }

  // E6 : déconnexion -> on efface la mémoire puis on revient à la connexion
  void seDeconnecter() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('connecte');
    await prefs.remove('nom');

    if (!mounted) return;
    Navigator.pop(context); // ferme le tiroir
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          // En-tête du tiroir : une image et le nom
          DrawerHeader(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/avatar.png'),
                ),
                const SizedBox(height: 10),
                Text(
                  nom,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Accueil'),
            onTap: () {
              Navigator.pop(context); // 1) fermer le tiroir
              // 2) ouvrir l'accueil
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.store),
            title: const Text('Produits'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProduitsPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('À propos'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AproposPage()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Déconnexion'),
            onTap: seDeconnecter,
          ),
        ],
      ),
    );
  }
}
