// E4 : téléchargement des produits depuis l'API DummyJSON
import 'dart:convert'; // pour jsonDecode

import 'package:http/http.dart' as http;

// Télécharge 20 produits et renvoie la liste "products"
Future<List> chargerProduits() async {
  // 1) on envoie la requête et on attend la réponse
  final reponse = await http.get(
    Uri.parse('https://dummyjson.com/products?limit=20'),
  );

  // 2) on transforme le texte JSON en données Dart (une Map)
  final donnees = jsonDecode(reponse.body);

  // 3) la liste des produits se trouve dans la clé 'products'
  return donnees['products'];
}

// Bonus : recherche de produits par un mot (ex. "phone")
Future<List> chercherProduits(String texte) async {
  // Uri.encodeComponent protège les espaces et les accents
  final reponse = await http.get(
    Uri.parse(
      'https://dummyjson.com/products/search?q=${Uri.encodeComponent(texte)}',
    ),
  );
  final donnees = jsonDecode(reponse.body);
  return donnees['products'];
}

// Bonus : les produits d'une catégorie (ex. "smartphones")
Future<List> chargerCategorie(String categorie) async {
  final reponse = await http.get(
    Uri.parse('https://dummyjson.com/products/category/$categorie'),
  );
  final donnees = jsonDecode(reponse.body);
  return donnees['products'];
}
