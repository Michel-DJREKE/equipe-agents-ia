---
name: decision-architecture
description: Prendre et documenter un choix technique (stack, hébergement, base de données, découpage, librairie) avec une matrice de critères et un ADR. À utiliser avant tout choix difficile à défaire.
modeSlugs:
  - architecte
---

# Décision d'architecture (ADR)

## 1. Critères (pondérez de 1 à 3 selon le projet)
Adéquation au besoin, coût total (offres gratuites et leurs limites), simplicité pour une petite
équipe, maturité et communauté, sécurité, performance, hébergement possible, réversibilité
(coût pour changer plus tard), compétences déjà présentes dans le dépôt.

## 2. Comparer 2 ou 3 options, pas plus
Tableau `| Critère | Poids | Option A | Option B | Option C |`, notes de 1 à 5.
Vérifiez les faits datés (versions, prix, quotas gratuits) dans la documentation officielle ou
demandez au `chercheur` : ne vous fiez pas à votre mémoire pour ces chiffres.

## 3. Principes par défaut (à écarter seulement avec une raison écrite)
- Le plus simple qui tient la charge prévue : monolithe modulaire avant microservices.
- Un seul langage côté front et back si possible (TypeScript).
- Base relationnelle (PostgreSQL) par défaut ; NoSQL seulement pour un besoin précis.
- Services gérés gratuits ou peu chers plutôt que serveurs à administrer.
- Secrets en variables d'environnement, jamais dans le code.

## 4. Écrire l'ADR : `docs/adr/NNNN-<titre>.md`
```
# NNNN. <Décision>
Date : AAAA-MM-JJ — Statut : proposé | accepté | remplacé par NNNN
## Contexte
## Options étudiées (tableau)
## Décision
## Conséquences (positives, négatives, ce qu'il faudra surveiller)
```
Ajoutez un schéma Mermaid dans `docs/architecture/` si plus de 3 composants interagissent.
Statut « proposé » tant que l'utilisateur n'a pas validé.
