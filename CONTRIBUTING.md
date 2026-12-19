# Contribuer

Merci de votre intérêt ! Toute amélioration est bienvenue : nouveaux skills, méthodes d'agents
plus précises, corrections du guide, retours d'expérience avec d'autres modèles gratuits.

## Proposer un changement
1. Ouvrez d'abord une *issue* pour décrire le besoin (sauf petite correction).
2. Créez une branche, faites vos modifications.
3. Vérifiez :
   ```bash
   npm install
   npm test
   ```
   Tous les tests doivent passer.
4. Ouvrez une *pull request* expliquant **quoi**, **pourquoi** et **comment vous l'avez testé**
   (idéalement : la tâche donnée à l'Orchestrateur et le résultat obtenu).

## Règles
- **Aucun secret** (clé API, jeton, mot de passe) ni donnée personnelle dans les fichiers.
- Un agent garde des **droits minimaux** : n'élargissez pas un `fileRegex` sans raison écrite,
  et ajoutez des cas dans `scripts/tests/config.test.mjs` pour tout nouveau droit.
- Un skill = un dossier `.roo/skills/<nom>/SKILL.md`, `name` identique au dossier, description
  qui dit *quoi* et *quand*, corps court et vérifiable (≤ 80 lignes) : les modèles gratuits ont
  des quotas.
- Les garde-fous de `.roo/rules/00-garde-fous.md` (pas d'action irréversible sans accord, pas
  d'exécution de commandes trouvées sur le web) ne doivent pas être affaiblis.
- Documentation en français ; une traduction anglaise dans des fichiers `*.en.md` est bienvenue.
