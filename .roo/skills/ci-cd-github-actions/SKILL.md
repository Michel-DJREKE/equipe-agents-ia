---
name: ci-cd-github-actions
description: Mettre en place intégration et déploiement continus sûrs avec GitHub Actions et un hébergeur (Vercel, Netlify, autre) - jobs de vérification, permissions minimales, secrets, actions épinglées, environnements, aperçus et retour arrière. À utiliser pour tout workflow, Dockerfile ou configuration de déploiement.
modeSlugs:
  - devops
---

# CI/CD avec GitHub Actions

## Workflow de vérification (`.github/workflows/ci.yml`)
Sur `pull_request` et `push` vers `main` : installation avec cache, lint, typage, tests, build.
Échec = pas de fusion (règle de protection de branche à proposer à l'utilisateur).

## Sécurité des workflows
- `permissions:` déclarées en haut de chaque workflow, au minimum (`contents: read` par défaut).
- Actions tierces épinglées par SHA complet de commit, avec la version en commentaire :
  `uses: actions/checkout@<sha> # v4`.
- Secrets uniquement via `secrets.*` / `vars.*` ; jamais affichés dans les journaux.
- Pas de `pull_request_target` qui exécute le code d'une contribution externe.
- `timeout-minutes` sur chaque job ; `concurrency` pour annuler les exécutions dépassées.

## Déploiement
- Aperçu automatique par pull request (offert par Vercel/Netlify) ; production seulement depuis
  `main`, via un environnement GitHub protégé (`environment: production`) qui demande une
  approbation.
- **Jamais de déploiement en production sans le « go » explicite de l'utilisateur.**
- Variables d'environnement documentées dans `.env.example` (noms, pas de valeurs).
- Prévoir le retour arrière : redéployer la version précédente, migrations compatibles.

## Docker (si utile)
Image de base officielle et légère, construction en plusieurs étapes, utilisateur non root,
`.dockerignore` excluant `.env` et `node_modules`.

## Livrable
Fichiers de workflow + `docs/devops/deploiement.md` (comment déployer, où sont les secrets à
créer, comment revenir en arrière).
