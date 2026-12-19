---
name: compte-rendu-reunion
description: Rédiger le compte rendu d'une réunion de la salle de réunion ou d'un point d'avancement - décisions, avis des agents, tâches attribuées avec échéance, mise à jour de journal/DECISIONS.md et journal/TACHES.md. À utiliser après chaque réunion ou décision.
modeSlugs:
  - secretaire
  - orchestrateur
---

# Compte rendu de réunion

## Entrée en tête de `journal/DECISIONS.md`
```
## AAAA-MM-JJ — <sujet>
Participants : utilisateur, <agents>
Question posée : <une phrase>
Avis :
| Agent | Position (d'accord / réserves / contre) | Argument principal |
Décision de l'utilisateur : <texte exact ou fidèle>
Raisons : <1 à 3 puces>
Options écartées : <option — raison>
Suites : tâches T-xx à T-yy (voir TACHES.md)
```

## Tâches dans `journal/TACHES.md`
Une ligne par tâche dans le tableau existant :
`| T-xx | <verbe + résultat attendu> | <agent> | AAAA-MM-JJ | <échéance ou —> | à faire |`
Une tâche = un agent responsable et un livrable vérifiable. Numérotation continue.

## Règles
- N'inventez aucune décision : si l'utilisateur n'a pas tranché, écrivez « en attente de
  décision » et la question à lui poser.
- Neutre et factuel ; pas de jugement sur les agents ou l'utilisateur.
- Ajoutez une ligne dans `journal/JOURNAL.md` pour l'action de mise à jour.
- Rapports périodiques (hebdomadaire, fin de projet) dans `docs/rapports/AAAA-MM-JJ-<sujet>.md` :
  fait, en cours, bloqué, décisions à prendre, prochaines étapes.
