---
name: design-system-accessible
description: Concevoir une charte et un design system sobre et accessible - design tokens (couleurs, typographie, espacements), états des composants, contrastes WCAG 2.2 AA, mobile d'abord. À utiliser pour toute maquette, charte ou composant d'interface.
modeSlugs:
  - designer
  - dev-front
---

# Design system accessible

## Tokens (fichier `docs/design/tokens.css` ou `src/styles/tokens.css`)
- Couleurs nommées par rôle, pas par teinte : `--color-bg`, `--color-surface`, `--color-text`,
  `--color-text-muted`, `--color-primary`, `--color-primary-contrast`, `--color-danger`,
  `--color-success`, `--color-border`, `--color-focus`. Prévoir un thème sombre.
- Typographie : 1 ou 2 familles maximum, échelle de 5 à 7 tailles (`--text-sm` … `--text-3xl`),
  interligne 1,5 pour le texte courant, 45 à 75 caractères par ligne.
- Espacements sur une grille de 4 px (`--space-1` = 4 px … `--space-8` = 64 px), rayons et ombres
  en 3 niveaux maximum.

## Accessibilité (WCAG 2.2 niveau AA) — non négociable
- Contraste texte ≥ 4,5:1 (≥ 3:1 pour le gros texte et les éléments d'interface).
- Focus clavier toujours visible et jamais masqué par un bandeau collant.
- Cibles cliquables d'au moins 24 × 24 px (44 px conseillé sur mobile).
- L'information n'est jamais portée par la couleur seule ; chaque champ a un libellé visible.
- Pas d'action uniquement par glisser-déposer ; mouvements réduits si `prefers-reduced-motion`.

## Composants : documenter chaque état
Par défaut, survol, focus, actif, désactivé, chargement, erreur, vide. Boutons : 1 principal par
écran. Formulaires : erreur sous le champ, en texte, avec la correction attendue.

## Livrables
`docs/design/charte.md` (principes, palette avec contrastes calculés, typographie), parcours en
liste numérotée ou Mermaid, tokens CSS. Mobile d'abord (360 px), puis 768 et 1280 px.
Évitez le style « générique IA » : une identité claire, peu de dégradés, des contenus réels.
