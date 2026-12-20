// E5 : détail d'un produit, avec quantité et total
import 'package:material_ui/material_ui.dart';

// StatefulWidget, car la quantité change
class ProduitPage extends StatefulWidget {
  // Les informations reçues par le constructeur
  final String titre;
  final num prix; // num : entier ou nombre à virgule
  final String image;
  final int stock;
  final num note; // bonus : la note du produit (rating)

  const ProduitPage({
    super.key,
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
    required this.note,
  });

  @override
  State<ProduitPage> createState() => _ProduitPageState();
}

class _ProduitPageState extends State<ProduitPage> {
  // La quantité commence à 1
  int quantite = 1;

  // Bouton − : on ne descend jamais sous 1
  void diminuer() {
    if (quantite > 1) {
      setState(() {
        quantite--;
      });
    }
  }

  // Bouton + : on ne dépasse jamais le stock
  void augmenter() {
    if (quantite < widget.stock) {
      setState(() {
        quantite++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Le total est recalculé à chaque setState
    final total = quantite * widget.prix;

    return Scaffold(
      appBar: AppBar(title: const Text('Produit')),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // La grande image du produit
            Image.network(
              widget.image,
              height: 200,
              webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
            ),
            const SizedBox(height: 16),
            Text(
              widget.titre,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              '${widget.prix} USD',
              style: const TextStyle(fontSize: 18, color: Colors.green),
            ),
            Text(
              'Stock : ${widget.stock}',
              style: const TextStyle(color: Colors.grey),
            ),
            // Bonus : la note avec une étoile
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: Colors.amber),
                Text('${widget.note}'),
              ],
            ),
            const SizedBox(height: 20),
            // La quantité avec les boutons − et +
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: diminuer,
                  icon: const Icon(Icons.remove_circle, color: Colors.orange),
                  iconSize: 36,
                ),
                Text('$quantite', style: const TextStyle(fontSize: 26)),
                IconButton(
                  onPressed: augmenter,
                  icon: const Icon(Icons.add_circle, color: Colors.green),
                  iconSize: 36,
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Le total avec 2 chiffres après la virgule
            Text(
              'Total : ${total.toStringAsFixed(2)} USD',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '$quantite × ${widget.titre} ajouté(s) au panier',
                    ),
                  ),
                );
              },
              child: const Text('Ajouter au panier'),
            ),
          ],
        ),
      ),
    );
  }
}
