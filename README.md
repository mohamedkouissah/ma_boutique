# Ma Boutique

Application Flutter réalisée pour l'examen TP de **Développement mobile** (Semestre 01 · 2026/2027, enseignant : Ahmed Ammar).

- **Nom et prénom :** Kouissah Mohamed
- **Groupe :** L-GL 3C.FR · SG2 (3e année Licence Génie Logiciel, groupe C, sous-groupe 2)

## Description

Une petite boutique en ligne : l'utilisateur se connecte, consulte la liste des produits téléchargés depuis Internet, ouvre le détail d'un produit, choisit une quantité et voit le total. L'application se souvient de la connexion.

## Les pages

| Fichier | Rôle | Exigence |
|---|---|---|
| `lib/main.dart` | Lancement, lecture de la mémoire, choix de la première page | E6 |
| `lib/login_page.dart` | Écran de connexion (logo, 2 champs, SnackBar si un champ est vide) | E1 |
| `lib/home_page.dart` | Accueil « Bonjour, nom ! » et bouton « Voir les produits » | E2 |
| `lib/my_drawer.dart` | Tiroir : Accueil, Produits, À propos, Déconnexion | E2, E6 |
| `lib/apropos_page.dart` | Page À propos (avatar, nom, groupe) | E3 |
| `lib/api.dart` | Téléchargement des produits avec `http` | E4 |
| `lib/produits_page.dart` | Liste des produits (`FutureBuilder` + `ListView.builder`) | E4 |
| `lib/produit_page.dart` | Détail, quantité (− / +) et total | E5 |

## Exigences

- **E1** Écran de connexion : `StatefulWidget`, `TextEditingController`, `obscureText`, `SnackBar`, `Navigator.pushReplacement`.
- **E2** Accueil et tiroir : `AppBar`, `Drawer` avec `DrawerHeader` et `ListTile`.
- **E3** Page À propos : `StatelessWidget`, image locale.
- **E4** Liste des produits chargée depuis l'API, une seule fois dans `initState`.
- **E5** Détail d'un produit : quantité entre 1 et le stock, total avec 2 décimales.
- **E6** Connexion mémorisée avec `shared_preferences` (clés `connecte` et `nom`).
- **E7** Dépôt GitHub public `ma_boutique` avec ce README.

## Bonus réalisés

- **Recherche** : un champ « Rechercher un produit » utilise `https://dummyjson.com/products/search?q=...` (fonction `chercherProduits` dans `api.dart`).
- **Catégories** : des puces (`ChoiceChip`) chargent `https://dummyjson.com/products/category/...` (fonction `chargerCategorie`), par exemple `smartphones`.
- **Note** : la note de chaque produit (`rating`) s'affiche avec une étoile `Icon(Icons.star)`, dans la liste et dans le détail.
- **Rafraîchir** : tirer la liste vers le bas la recharge grâce à `RefreshIndicator`.

## Paquets utilisés

- [`http`](https://pub.dev/packages/http) : télécharger les produits.
- [`shared_preferences`](https://pub.dev/packages/shared_preferences) : mémoriser la connexion.

## API

[DummyJSON](https://dummyjson.com) : `https://dummyjson.com/products?limit=20` (gratuite, sans compte ni clé).

## Lancer le projet

```bash
flutter pub get
flutter run -d chrome
```
