// E4 : liste des produits
import 'package:material_ui/material_ui.dart';

import 'api.dart';
import 'produit_page.dart';

// StatefulWidget : le téléchargement est lancé une seule fois
class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  // Le "futur" résultat du téléchargement
  late Future<List> produits;

  // initState : appelée une seule fois (et pas dans build)
  @override
  void initState() {
    super.initState();
    produits = chargerProduits();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      // FutureBuilder se reconstruit quand le téléchargement avance
      body: FutureBuilder<List>(
        future: produits,
        builder: (context, snapshot) {
          // 1) en attente : cercle de chargement
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2) erreur : on affiche un message
          if (snapshot.hasError) {
            return const Center(
              child: Text('Erreur : impossible de charger les produits'),
            );
          }

          // 3) succès : on affiche la liste
          final liste = snapshot.data!;
          return ListView.builder(
            itemCount: liste.length,
            itemBuilder: (context, index) {
              final produit = liste[index];
              return ListTile(
                // Image du produit (fallback = obligatoire pour Chrome)
                leading: Image.network(
                  produit['thumbnail'],
                  width: 56,
                  webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                ),
                title: Text(produit['title']),
                subtitle: Text('${produit['price']} USD'),
                // Appui : on ouvre le détail en passant les infos au constructeur
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProduitPage(
                        titre: produit['title'],
                        prix: produit['price'],
                        image: produit['thumbnail'],
                        stock: produit['stock'],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
