// E4 : liste des produits (+ bonus : recherche, catégorie, note, rafraîchir)
import 'dart:ui'; // pour PointerDeviceKind (souris, doigt)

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

  // Bonus : le texte de la recherche
  final rechercheController = TextEditingController();

  // Bonus : la catégorie choisie ('Tous' = tous les produits)
  String categorie = 'Tous';
  final List<String> categories = [
    'Tous',
    'smartphones',
    'laptops',
    'beauty',
    'fragrances',
    'groceries',
  ];

  // initState : appelée une seule fois (et pas dans build)
  @override
  void initState() {
    super.initState();
    produits = chargerProduits();
  }

  // Choisit la bonne requête selon la recherche et la catégorie
  Future<List> chargerListe() {
    final texte = rechercheController.text;
    if (texte.isNotEmpty) {
      return chercherProduits(texte);
    }
    if (categorie != 'Tous') {
      return chargerCategorie(categorie);
    }
    return chargerProduits();
  }

  // Bonus : lancer la recherche
  void rechercher() {
    setState(() {
      categorie = 'Tous'; // la recherche se fait dans tous les produits
      produits = chargerListe();
    });
  }

  // Bonus : choisir une catégorie
  void choisirCategorie(String nouvelleCategorie) {
    setState(() {
      categorie = nouvelleCategorie;
      rechercheController.clear(); // on vide la recherche
      produits = chargerListe();
    });
  }

  // Bonus : tirer la liste vers le bas pour la recharger
  Future<void> rafraichir() async {
    setState(() {
      produits = chargerListe();
    });
    await produits; // le cercle reste affiché jusqu'à la fin
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // tout aligné à gauche
        children: [
          // Bonus : champ de recherche
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: rechercheController,
              decoration: InputDecoration(
                labelText: 'Rechercher un produit',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: rechercher,
                ),
              ),
              onSubmitted: (texte) => rechercher(), // touche Entrée
            ),
          ),
          // Bonus : les catégories (une puce par catégorie)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final c in categories)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(c),
                      selected: categorie == c,
                      onSelected: (choisi) => choisirCategorie(c),
                    ),
                  ),
              ],
            ),
          ),
          // La liste prend toute la place qui reste
          Expanded(
            // FutureBuilder se reconstruit quand le téléchargement avance
            child: FutureBuilder<List>(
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
                // Bonus : RefreshIndicator = tirer vers le bas pour recharger
                // ScrollConfiguration : dans Chrome, permet de tirer la
                // liste avec la souris (sinon seulement avec le doigt)
                return ScrollConfiguration(
                  behavior: ScrollConfiguration.of(context).copyWith(
                    dragDevices: {
                      PointerDeviceKind.touch,
                      PointerDeviceKind.mouse,
                    },
                  ),
                  child: RefreshIndicator(
                    onRefresh: rafraichir,
                    child: ListView.builder(
                      // la liste peut toujours défiler, même si elle est courte
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: liste.length,
                      itemBuilder: (context, index) {
                        final produit = liste[index];
                        return ListTile(
                          // Image du produit (fallback = obligatoire pour Chrome)
                          leading: Image.network(
                            produit['thumbnail'],
                            width: 56,
                            webHtmlElementStrategy:
                                WebHtmlElementStrategy.fallback,
                          ),
                          title: Text(produit['title']),
                          // Le prix, puis la note avec une étoile (bonus)
                          subtitle: Row(
                            children: [
                              Text('${produit['price']} USD'),
                              const SizedBox(width: 16),
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 16,
                              ),
                              Text('${produit['rating']}'),
                            ],
                          ),
                          // Appui : on ouvre le détail en passant les infos
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProduitPage(
                                  titre: produit['title'],
                                  prix: produit['price'],
                                  image: produit['thumbnail'],
                                  stock: produit['stock'],
                                  note: produit['rating'],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
