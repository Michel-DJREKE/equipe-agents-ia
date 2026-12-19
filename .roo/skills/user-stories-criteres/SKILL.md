---
name: user-stories-criteres
description: Rédiger un besoin en user stories prêtes à développer - format INVEST, critères d'acceptation Given/When/Then, priorisation MoSCoW, cas limites. À utiliser pour toute spécification fonctionnelle ou backlog.
modeSlugs:
  - analyste
---

# User stories et critères d'acceptation

## Format d'une story
```
### US-012 : <titre court>
En tant que <rôle>, je veux <action> afin de <bénéfice>.
Priorité : Must | Should | Could | Won't (cette version)
Critères d'acceptation :
- Étant donné <contexte>, quand <action>, alors <résultat observable>.
- ...
Cas limites : champ vide, doublon, utilisateur non connecté, réseau coupé, très longue saisie.
Hors périmètre : ...
```

## Contrôle INVEST (chaque story)
Indépendante, Négociable, apporte de la Valeur, Estimable, Small (réalisable en 1 à 3 jours),
Testable (chaque critère se vérifie par oui/non). Si une story échoue, découpez-la.

## Méthode
1. Listez les rôles (visiteur, client, admin…) et leurs 3 objectifs principaux.
2. Écrivez le parcours principal de bout en bout, puis une story par étape.
3. Ajoutez les exigences non fonctionnelles en stories ou critères : accessibilité (WCAG 2.2 AA),
   performance (page utile en moins de 2,5 s sur mobile), RGPD (consentement, suppression du
   compte), sécurité (droits par rôle).
4. Priorisez en MoSCoW : le « Must » doit former un produit utilisable à lui seul (MVP).
5. Livrez `docs/specs/<sujet>.md` + `docs/backlog/backlog.md` (tableau `| ID | Story | Priorité | Statut |`).

Questions ouvertes : listez-les en fin de document au lieu d'inventer une réponse.
