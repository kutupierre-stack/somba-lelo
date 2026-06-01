# Contrat API — Somba Lelo Mobile

Document de référence pour l’équipe API et le chargé de connexion.  
Les chemins ci-dessous sont ceux utilisés dans `lib/features/**/data/api_*_repository.dart`.

## Configuration

| Variable | Description |
|----------|-------------|
| `API_BASE_URL` | Ex. `https://api.sombalelo.com/api/v1` |
| Header | `Authorization: Bearer <token>` |

## Auth

| Méthode | Chemin | Body | Réponse |
|---------|--------|------|---------|
| POST | `/auth/login` | `{ email, password }` | `{ accessToken, user: { id, email, displayName, role } }` |
| POST | `/auth/register` | `{ email, password, displayName, role: "buyer" }` | idem |
| GET | `/auth/me` | — | `{ user: { … } }` ou profil à la racine |
| POST | `/auth/logout` | — | optionnel |

## Produits

| Méthode | Chemin | Query | Réponse |
|---------|--------|-------|---------|
| GET | `/products` | `categoryId`, `search`, `sellerId` | `[Product]` ou `{ data: [Product] }` |
| GET | `/products/:id` | — | `Product` |

### Modèle `Product` (champs utilisés par Flutter)

```json
{
  "id": "string",
  "name": "string",
  "price": 45000,
  "currency": "CDF",
  "description": "string",
  "imageUrl": "string",
  "images": ["string"],
  "categoryId": "string",
  "categoryName": "string",
  "sellerId": "string",
  "shopName": "string",
  "stock": 12,
  "status": "Actif",
  "brand": "string",
  "likes": 0
}
```

## Boutiques

| Méthode | Chemin | Réponse |
|---------|--------|---------|
| GET | `/shops/:id` | `Shop` |
| GET | `/shops/:id/products` | liste `Product` |

## Commandes

| Méthode | Chemin | Body / Réponse |
|---------|--------|----------------|
| GET | `/orders/me` | liste `Order` |
| POST | `/orders` | `{ items: [{ productId, quantity, price, name }], deliveryAddress, deliveryFee, notes? }` → `Order` |

### Modèle `Order`

```json
{
  "id": "string",
  "orderNumber": "CMD-123",
  "status": "Non assigné",
  "items": [{ "productId", "name", "quantity", "unitPrice" }],
  "total": 58000,
  "currency": "CDF",
  "deliveryFee": 13000,
  "createdAt": "ISO-8601"
}
```

## À prévoir (placeholders dans l’app)

| Feature | Endpoint suggéré |
|---------|------------------|
| Wallet | `GET /wallet/me`, `GET /wallet/transactions` |
| Vidéos | `GET /videos`, likes/comments |

## Notes

- Frais de livraison par défaut côté mobile : **13 000 CDF** (aligné sur l’app React).
- En cas d’erreur : `{ "message": "...", "code": "..." }` (géré par `ApiException`).
