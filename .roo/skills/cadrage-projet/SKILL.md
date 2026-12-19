---
name: cadrage-projet
description: Transformer la demande d'un projet (site, appli, outil) en plan d'équipe - questions de cadrage, lots, agent responsable de chaque lot, ordre et critères de fin. À utiliser dès qu'un nouveau projet ou une grosse fonctionnalité arrive.
modeSlugs:
  - orchestrateur
---

# Cadrage d'un projet

## 1. Comprendre (avant toute délégation)
Si l'une de ces informations manque et change le résultat, posez **au plus 3 questions** en une
fois (avec une réponse proposée par défaut pour chacune) :
- But et public visé ; ce qui compte comme réussite (chiffre ou fait observable).
- Contraintes : budget (gratuit ?), délai, hébergement, technologies imposées, langue.
- Existant : dépôt, maquettes, contenus, comptes déjà ouverts.
Sinon, prenez les hypothèses les plus courantes et écrivez-les dans le plan.

## 2. Découper en lots (5 à 9 lots maximum)
Ordre type pour un produit web :
1. `analyste` : besoin, user stories, critères d'acceptation → `docs/specs/`
2. `architecte` : choix techniques et ADR → `docs/architecture/`, `docs/adr/`
3. `designer` : parcours, charte, design tokens → `docs/design/`
4. `expert-bdd` : schéma et migrations
5. `dev-back` puis `dev-front` : implémentation par petites tranches livrables
6. `testeur-qa` : tests et rapport → `docs/qa/`
7. `expert-securite`, `expert-perf`, `expert-seo` : audits avant mise en ligne
8. `devops` : CI et déploiement (jamais sans le « go » de l'utilisateur)
9. `redacteur` (README, guide) et `secretaire` (compte rendu, journal)
Sautez les lots inutiles : un petit script n'a pas besoin de designer ni de SEO.

## 3. Écrire le plan dans `docs/plans/AAAA-MM-JJ-<projet>.md`
Tableau : `| # | Lot | Agent | Entrées | Livrable (chemin) | Critère de fin | Dépend de |`
Puis les hypothèses retenues, les risques (3 maximum) et ce que l'utilisateur doit valider.

## 4. Déléguer
Un `new_task` par lot, dans l'ordre des dépendances. Chaque message contient : contexte
(2-3 lignes), objectif, périmètre (fichiers autorisés), livrable attendu (chemin exact), critère
de fin, et les faits déjà connus (pour que l'agent ne relise pas tout).

## 5. Contrôler
Utilisez le skill `revue-livrables` sur chaque retour avant de passer au lot suivant.
