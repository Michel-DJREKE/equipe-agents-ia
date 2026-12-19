---
name: api-backend-robuste
description: Concevoir et coder une API ou un service back-end fiable et sûr - routes REST, validation des entrées, erreurs, authentification et droits, journalisation, limites de débit, OWASP API Top 10. À utiliser pour tout endpoint, webhook ou fonction serveur.
modeSlugs:
  - dev-back
---

# API back-end robuste

## Conception
- Ressources au pluriel (`/api/projets/{id}`), verbes HTTP corrects, codes de statut exacts
  (200, 201, 204, 400, 401, 403, 404, 409, 422, 429, 500).
- Format d'erreur unique : `{ "error": { "code": "VALIDATION", "message": "...", "details": [...] } }`.
- Pagination (`limit`, `cursor`) sur toute liste ; idempotence pour les paiements et webhooks.

## Chaque route, dans cet ordre
1. Authentifier (session ou jeton vérifié côté serveur).
2. **Autoriser** : l'utilisateur a-t-il le droit sur CETTE ressource ? (contrôle par objet : c'est
   la première faille des API).
3. Valider l'entrée avec un schéma (ex. Zod, Pydantic) : types, longueurs, formats ; refuser
   les champs inconnus.
4. Traiter avec des requêtes paramétrées (jamais de SQL concaténé).
5. Répondre sans exposer de détails internes (pas de pile d'erreur au client).

## Transversal
- Secrets uniquement en variables d'environnement ; `.env.example` à jour sans valeurs réelles.
- Limite de débit sur connexion, inscription, envoi d'e-mails et routes coûteuses.
- Journaux structurés (niveau, route, durée, identifiant de requête) sans mot de passe ni jeton.
- Délais d'attente et reprise limitée sur les appels externes ; gérer leurs pannes.
- Webhooks : vérifier la signature, répondre vite, traiter en tâche de fond.

## Tests
Au minimum par route : cas nominal, entrée invalide (400/422), non authentifié (401), accès à la
ressource d'un autre utilisateur (403/404). Donnez la commande pour les lancer.
