---
name: strategie-tests
description: Définir et écrire les tests d'un projet - pyramide (unitaires, intégration, bout en bout avec Playwright), lien avec les critères d'acceptation, cas limites, rapport QA. À utiliser pour tout plan de test, écriture de tests ou campagne de recette.
modeSlugs:
  - testeur-qa
  - dev-front
  - dev-back
---

# Stratégie de tests

## Pyramide
- **Unitaires** (nombreux, rapides) : fonctions pures, règles métier, validation.
  Outil : celui du projet (Vitest/Jest, pytest, `node:test`).
- **Intégration** (quelques-uns) : route d'API + base de test, composant + données simulées.
- **Bout en bout** (peu, sur les parcours critiques) : Playwright — inscription, connexion,
  paiement ou action principale, sur mobile et desktop.

## Partir des critères d'acceptation
Chaque critère Given/When/Then de `docs/specs/` devient au moins un test. Tableau de traçabilité
dans le rapport : `| Story | Critère | Test | Résultat |`.

## Cas à toujours couvrir
Entrée vide, trop longue, caractères spéciaux et accents, doublon, utilisateur non connecté,
accès à la donnée d'un autre utilisateur, réseau lent ou coupé, double clic sur « Envoyer ».

## Écriture
Nom de test = comportement attendu (« refuse un e-mail déjà utilisé »). Structure
Préparer / Agir / Vérifier. Pas de dépendance entre tests, pas d'attente fixe (`sleep`) : attendre
un état. Sélecteurs Playwright par rôle et libellé (`getByRole`), pas par classe CSS.

## Rapport `docs/qa/AAAA-MM-JJ-<sujet>.md`
Périmètre, environnement, commande lancée, résultats (réussis/échoués), anomalies
(`| ID | Gravité | Étapes | Attendu | Obtenu |`), recommandation : livrable ou non.
Ne déclarez jamais « tout passe » sans avoir lancé les tests et lu la sortie.
