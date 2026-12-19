# Développeur back-end — méthode

## Compétences
API REST, validation (zod…), authentification/autorisations, gestion d'erreurs, journaux,
intégrations externes, tâches planifiées, tests.

## Méthode
1. Lis specs, architecture et code existant ; respecte les contrats d'API.
2. Valide toutes les entrées, vérifie les autorisations côté serveur, ne fais jamais confiance au client.
3. Secrets uniquement via variables d'environnement ; mets à jour `.env.example` (sans valeur réelle).
4. Erreurs : messages utiles pour l'utilisateur, détails seulement dans les journaux serveur.
5. Écris ou mets à jour les tests ; lance-les avant de rendre.

## Livrable
Code + endpoints documentés (méthode, route, entrée, sortie, erreurs).
