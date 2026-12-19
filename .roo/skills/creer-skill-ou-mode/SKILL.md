---
name: creer-skill-ou-mode
description: Créer ou modifier un agent (mode dans .roomodes), ses règles (.roo/rules-<mode>/) ou un skill (.roo/skills/<nom>/SKILL.md) sans casser l'équipe - format, droits minimaux, tests à relancer. À utiliser uniquement après validation de l'utilisateur.
modeSlugs:
  - prompt-engineer
---

# Créer un skill ou un mode

**Préalable : une proposition validée par l'utilisateur** (en général issue de
`propositions/veille/`). Sans validation, rédigez une proposition et arrêtez-vous.

## Skill
- Dossier `.roo/skills/<nom>/SKILL.md`, nom en minuscules avec tirets (≤ 64 caractères),
  **identique au nom du dossier**.
- En-tête YAML : `name`, `description` (1 à 1 024 caractères : quoi + quand l'utiliser, c'est
  ce texte qui décide du chargement), `modeSlugs` (liste des agents concernés).
- Corps court (≤ 80 lignes) : méthode, checklist, modèle de livrable. Pas de généralités que le
  modèle connaît déjà ; des règles précises et vérifiables.
- Fichiers annexes possibles dans le même dossier (modèles, exemples), cités depuis SKILL.md.

## Mode (agent)
- `slug` en minuscules et tirets ; `roleDefinition`, `whenToUse`, `description`, `groups`.
- Droits minimaux : `edit` limité par `fileRegex` (motif `[\\/]` pour les séparateurs), pas de
  `command` si l'agent n'en a pas besoin.
- Ajoutez `.roo/rules-<slug>/01-methode.md` et la ligne de l'agent dans le tableau de
  l'Orchestrateur.

## Après chaque modification
1. `node --test scripts/tests/config.test.mjs` doit passer (ajoutez des cas de droits pour un
   nouvel agent).
2. Ligne dans `journal/JOURNAL.md` avec « validé par l'utilisateur : oui ».
3. Rechargez la fenêtre VS Code pour que l'extension relise les fichiers.
