---
name: core-web-vitals
description: Mesurer et améliorer la vitesse d'un site - Core Web Vitals (LCP, INP, CLS), Lighthouse, poids des pages, images, polices, JavaScript, cache. À utiliser pour tout audit ou optimisation de performance web.
modeSlugs:
  - expert-perf
  - dev-front
---

# Core Web Vitals

## Seuils « bons » (75e centile des visites, mobile)
- **LCP** (affichage du contenu principal) ≤ 2,5 s
- **INP** (réactivité aux interactions) ≤ 200 ms
- **CLS** (stabilité visuelle) ≤ 0,1

## Mesurer avant de corriger
Lighthouse en mode mobile (Chrome DevTools ou `npx lighthouse <url> --view`, avec accord),
PageSpeed Insights pour les données réelles si le site est public. Notez les chiffres avant/après.

## Causes fréquentes et remèdes
- **LCP lent** : image principale trop lourde ou chargée tard → la précharger, format AVIF/WebP,
  dimensions adaptées ; serveur lent → cache, CDN, rendu statique quand possible ; CSS bloquant.
- **INP élevé** : longs scripts au clic → découper le travail, différer le non-essentiel,
  réduire les scripts tiers (chat, analytics, publicités).
- **CLS** : images et iframes sans dimensions, polices qui changent la mise en page, bandeaux
  insérés en haut de page → réserver la place.
- **Poids** : JavaScript découpé par route, suppression du code mort, compression (Brotli),
  en-têtes de cache longs sur les fichiers versionnés.

## Rapport `docs/audits/performance/AAAA-MM-JJ-<page>.md`
Mesures (avant), 5 actions classées par gain estimé / effort, agent chargé de chacune
(`dev-front`, `dev-back`, `devops`), mesures après si disponibles.
