# Design — Somba Lelo Mobile

## Contexte

L’app Flutter **ne doit pas reprendre** l’identité du site React `somba-lelo-marketplace` (rouge vif + jaune).  
Elle partage les **fonctionnalités** (catalogue, panier, commandes…) mais possède sa **propre charte** pour le mobile et le public congolais.

Les maquettes dans `public/images/` servent de **référence UX** (structure, arrondis, promos), **pas** de palette (rose/magenta beauté).

## Direction : « Marché vivant »

| Rôle | Couleur | Hex | Usage |
|------|---------|-----|--------|
| Primaire | Vert forêt | `#047857` | Logo, navigation active, prix, confiance |
| Accent | Terre cuite | `#EA580C` | Bouton « Acheter », promos, urgence |
| Rivière | Bleu | `#0369A1` | Liens, livraison, infos |
| Fond | Crème chaud | `#FAF8F5` | Arrière-plan écrans |
| Texte | Pierre chaude | `#1C1917` | Titres et corps |
| Pied de page | Vert nuit | `#1C2B28` | Footer |

## Ce qu’on ne reprend **pas** du site web

- Rouge `#dc2626` comme couleur de marque
- Jaune `#eab308` pour les CTA
- Copie visuelle 1:1 des sections (même hiérarchie fonctionnelle OK)

## Ce qu’on garde (UX)

- Accueil : hero → filtres → produits par catégorie → avis → sécurité → footer
- Cartes produit horizontales, badge catégorie, deux actions (détail / achat)
- Header avec logo **SL**, panier, vidéos, profil

## Évolution

Quand la charte finale sera validée par l’équipe (logo, typo, illustrations locales), mettre à jour uniquement :

- `lib/core/theme/app_colors.dart`
- `lib/core/theme/app_theme.dart`
- Assets dans `public/images/` (logo, bannières)
