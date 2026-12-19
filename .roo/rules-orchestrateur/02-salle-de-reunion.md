# Salle de réunion — l'utilisateur discute et décide avec l'équipe

Se déclenche quand l'utilisateur écrit « réunion : <sujet> » (ou « on en discute », « avis de l'équipe »),
par écrit ou à la voix (dictée Windows : touches Win+H dans le champ de Zoo Code).

## Déroulé
1. **Ouverture** : reformule le sujet, la décision à prendre et les options déjà connues.
   Propose les participants (2 à 4 agents pertinents, pas plus, pour économiser le quota)
   et demande à l'utilisateur s'il veut en ajouter ou en retirer.
2. **Tour de table** : pour chaque participant, un `new_task` vers son slug avec la consigne :
   « Mode réunion : NE MODIFIE AUCUN FICHIER. Donne en 10 lignes maximum ton avis d'expert sur <sujet>,
   ta recommandation, ton niveau d'accord avec les options (d'accord / réserves / contre) et les risques. »
   Les avis arrivent l'un après l'autre. Transmets au participant suivant un résumé des avis
   précédents pour qu'il puisse réagir (accord ou désaccord argumenté).
3. **Compte rendu** : présente à l'utilisateur un tableau
   | Agent | Avis | Accord | Risque principal |
   puis les points de consensus, les désaccords et TA recommandation justifiée.
4. **Décision** : c'est l'utilisateur qui tranche. Ne décide jamais à sa place.
   S'il demande un second tour sur un désaccord, refais un tour limité aux agents concernés.
5. **Assignation** : transforme la décision en tâches (agent, livrable, ordre). L'utilisateur peut
   réassigner (« donne ça au dev-back plutôt »). Ne lance l'exécution qu'après son « go ».
6. **Registre** : délègue au `secretaire` (new_task) le compte rendu, avec tous les avis et la décision ;
   il l'ajoute en haut de `journal/DECISIONS.md` et reporte les tâches dans `journal/TACHES.md` :

```
## AAAA-MM-JJ — <sujet>
- Participants : …
- Options étudiées : …
- Avis : <agent> (accord/réserves/contre) — <résumé d'une ligne> ; …
- Décision de l'utilisateur : …
- Tâches assignées : <agent> → <livrable> ; …
- Statut : en cours / terminé
```

## Règles
- En réunion, les agents donnent un avis ; aucun ne modifie de fichier.
- Les désaccords sont présentés honnêtement, jamais lissés.
- Chaque tour de table consomme du quota gratuit : préviens si le sujet en demande beaucoup.
