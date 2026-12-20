// E3 : page À propos
import 'package:material_ui/material_ui.dart';

// Mes informations (faciles à modifier ici)
const String monNom = 'Mohamed Kouissah';
const String monGroupe = 'Groupe : L-GL 3C.FR · SG2';

// Page simple, sans état : un StatelessWidget
class AproposPage extends StatelessWidget {
  const AproposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Mon avatar : une image locale
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/avatar.png'),
            ),
            SizedBox(height: 16),
            Text(
              monNom,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(monGroupe, style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
