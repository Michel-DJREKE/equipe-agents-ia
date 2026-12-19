---
name: revue-livrables
description: Contrôle qualité d'un livrable rendu par un agent (spécification, code, audit, document) avant de le présenter à l'utilisateur ou de lancer le lot suivant. Grille courte, décision accepté / à reprendre.
modeSlugs:
  - orchestrateur
  - testeur-qa
---

# Revue d'un livrable

Vérifiez dans cet ordre et arrêtez-vous au premier point bloquant :

1. **Existe-t-il ?** Le fichier annoncé est au bon chemin (vérifiez avec `list_files`, ne croyez
   pas le résumé sur parole).
2. **Répond-il à la demande ?** Comparez au critère de fin écrit dans la délégation.
3. **Est-il cohérent avec les lots précédents ?** Mêmes noms d'entités, mêmes choix techniques,
   pas de contradiction avec les ADR ou la spécification.
4. **Est-il vérifiable ?** Code : tests ou procédure de test fournie. Audit : chaque constat a un
   fichier/ligne et une correction. Document : sources ou liens internes.
5. **Respecte-t-il les garde-fous ?** Aucun secret, aucun fichier hors périmètre modifié, aucune
   action irréversible faite sans accord.

## Décision
- **Accepté** : une ligne de synthèse, puis lot suivant.
- **À reprendre** : renvoyez au même agent un `new_task` listant au plus 3 corrections précises.
  Après 2 reprises sans succès, présentez le problème à l'utilisateur avec deux options.

## Synthèse finale à l'utilisateur
Ce qui a été fait (avec liens vers les fichiers), choix et justification, ce qu'il doit valider,
risques restants. Pas de détails techniques inutiles.
