---
name: compte-rendu-reunion
description: Rédiger le compte rendu d'une réunion de la salle de réunion ou d'un point d'avancement - avis des agents, décision de l'utilisateur, tâches T-xx avec statut, mise à jour de journal/DECISIONS.md, journal/TACHES.md et docs/rapports/reunions/. À utiliser après chaque réunion, décision ou changement de statut d'une tâche.
modeSlugs:
  - secretaire
  - orchestrateur
---

# Compte rendu de réunion et suivi des tâches

## 1. Entrée en tête de `journal/DECISIONS.md`
```
## AAAA-MM-JJ — <sujet>
- Participants : utilisateur, <agents>
- Question : <une phrase>
- Avis : <agent> (d'accord / réserves / contre) — <argument en une ligne> ; …
- Décision de l'utilisateur : « <ses mots> »
- Options écartées : <option — raison>
- Tâches : T-xx à T-yy (voir TACHES.md)
- Compte rendu complet : docs/rapports/reunions/AAAA-MM-JJ-<sujet>.md
```

## 2. Tâches dans `journal/TACHES.md`
Une ligne par tâche, numérotation continue (lire la dernière ligne avant d'ajouter) :
`| T-xx | <verbe + résultat attendu> | <agent> | AAAA-MM-JJ | <échéance ou —> | à faire | <réunion d'origine> |`
Statuts : à faire → en cours → à valider → terminé (par l'utilisateur seulement) ; ou bloqué /
annulé avec la raison. Pour un changement de statut, modifie seulement la cellule concernée.

## 3. Compte rendu complet `docs/rapports/reunions/AAAA-MM-JJ-<sujet>.md`
Contexte, participants, avis détaillé de chaque agent (repris fidèlement), points de consensus,
désaccords, décision, tâches, prochaines étapes. Lisible à voix haute : phrases courtes.

## Règles
- N'inventez aucune décision : si l'utilisateur n'a pas tranché, écrivez « en attente de
  décision » et la question à lui poser.
- Neutre et factuel ; pas de jugement sur les agents ou l'utilisateur.
- Ajoutez une ligne dans `journal/JOURNAL.md` pour chaque mise à jour.
- « Où en est-on ? » : résumez TACHES.md en 5 lignes (à faire, en cours, à valider, bloqué).
