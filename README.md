# Somba Lelo — Application mobile (Flutter)

Application acheteur pour la marketplace Somba Lelo.  
Le back-end est une **API REST** (équipe API) ; le **chargé de connexion** configure l’URL et valide les endpoints.

## Démarrage rapide

```bash
cd somba-lelo-mobile
flutter pub get
flutter run
```

Par défaut l’app tourne en **mode démo** (données fictives, sans API).

## Modes d’exécution

| Mode | Commande |
|------|----------|
| Démo (mock) | `flutter run` |
| API réelle | `flutter run --dart-define=USE_MOCK_API=false --dart-define=API_BASE_URL=https://votre-api.com/api/v1` |

Sur émulateur Android, l’hôte local est `http://10.0.2.2:PORT` (défaut dans `AppConfig`).

## Identité visuelle

L’app mobile a une charte **propre** (vert + terre cuite + fond crème), volontairement **différente** du site React rouge/jaune. Détails : [`docs/DESIGN.md`](docs/DESIGN.md).

## Structure du projet

```
lib/
  core/           # Config, Dio, thème, router
  shared/         # Modèles, widgets communs
  features/       # auth, home, products, cart, checkout, orders, profile…
```

Chaque feature expose une **interface** (`*_repository.dart`) et deux implémentations :

- `mock_*_repository.dart` — développement UI
- `api_*_repository.dart` — HTTP (chemins dans `docs/API_CONTRACT.md`)

## Écrans (parcours acheteur)

- Accueil / catalogue / recherche / catégories
- Détail produit & boutique
- Panier (stockage local)
- Auth, checkout, commandes
- Profil, wallet & vidéos (placeholders API)

## Équipe

| Rôle | Action |
|------|--------|
| **Flutter (vous)** | UI + repositories + modèles |
| **API** | Endpoints + auth JWT |
| **Connexion** | `API_BASE_URL`, mapping JSON, tests d’intégration |

Voir `docs/API_CONTRACT.md` pour la liste des endpoints attendus.
