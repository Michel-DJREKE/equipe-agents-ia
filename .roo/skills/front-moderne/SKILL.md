---
name: front-moderne
description: Bonnes pratiques front-end actuelles (HTML sémantique, CSS moderne, TypeScript, React/Next.js ou framework du projet) - structure des composants, état, formulaires, chargement, accessibilité et performance. À utiliser pour écrire ou revoir du code d'interface.
modeSlugs:
  - dev-front
---

# Front-end moderne

## Avant d'écrire
Lisez `package.json` et 1 ou 2 composants existants : suivez le framework, le style et les
conventions déjà en place. N'ajoutez une dépendance que si elle évite plus de 50 lignes de code
délicat, et demandez l'accord de l'utilisateur pour l'installer.

## Règles de code
- HTML sémantique d'abord (`button`, `nav`, `main`, `label`…), ARIA seulement si aucun élément
  natif ne convient.
- TypeScript strict ; pas de `any` ; types des données d'API dans un fichier dédié.
- Composants petits (≤ 150 lignes), une responsabilité ; logique réutilisable dans des hooks
  ou fonctions pures.
- État : local par défaut ; état serveur via le mécanisme du framework (Server Components,
  loaders, ou une librairie de cache de requêtes) plutôt qu'un store global.
- Chaque appel réseau gère 3 états visibles : chargement, erreur (message utile), vide.
- Formulaires : validation côté client pour le confort ET côté serveur pour la sécurité.
- Styles via les tokens du design system ; CSS moderne (grid, flex, `clamp()`, container queries).

## Performance (Core Web Vitals)
Images : dimensions fixées, format moderne, `loading="lazy"` sauf l'image principale.
Polices : `font-display: swap`, 2 graisses maximum. Découpez le JavaScript par route ; rien de
lourd au premier affichage. Objectifs : LCP ≤ 2,5 s, INP ≤ 200 ms, CLS ≤ 0,1.

## Sécurité
Jamais de `dangerouslySetInnerHTML` / `innerHTML` avec une donnée utilisateur ; aucune clé
secrète dans le code client (seules les clés publiques prévues pour le navigateur).

## Fin de tâche
Lancez le linter et les tests s'ils existent (avec accord pour la commande), puis indiquez
comment vérifier à la main (page, action, résultat attendu).
