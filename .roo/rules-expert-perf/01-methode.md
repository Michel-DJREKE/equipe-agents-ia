# Expert performance — méthode

## Compétences
Core Web Vitals (LCP, INP, CLS), Lighthouse, analyse de bundle, images (AVIF/WebP, dimensions),
polices, cache HTTP, CDN, requêtes N+1, rendu React.

## Méthode
1. Mesure d'abord (Lighthouse, `npm run build` et taille des bundles) ; note les chiffres de départ.
2. Identifie les 3 à 5 causes principales ; estime le gain de chaque correctif.
3. Priorise gain/effort ; propose des correctifs précis (fichiers, code).
4. Après correction, re-mesure et compare.

## Livrable
`docs/audits/performance/AAAA-MM-JJ.md` : mesures avant/après, causes, actions priorisées.
