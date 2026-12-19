---
name: seo-technique
description: Optimiser la visibilité d'un site dans les moteurs de recherche et les réponses des assistants IA - balises title/meta, structure des titres, données structurées schema.org, sitemap, robots.txt, URL canoniques, maillage, contenu utile. À utiliser pour tout audit ou travail SEO.
modeSlugs:
  - expert-seo
---

# SEO technique

## Indexation
- `robots.txt` n'interdit pas les pages utiles ; `sitemap.xml` à jour et déclaré dedans.
- Une URL canonique par page (`<link rel="canonical">`), pas de contenu dupliqué (http/https,
  avec/sans `www`, paramètres).
- Pages importantes accessibles en HTML sans dépendre uniquement du JavaScript.
- Codes HTTP justes : 301 pour un déplacement, 404 réelle pour une page absente.

## Chaque page
- `title` unique (≈ 50-60 caractères, mot-clé principal au début) et `meta description`
  (≈ 140-160 caractères, incite au clic).
- Un seul `h1`, puis `h2`/`h3` dans l'ordre ; texte alternatif sur les images utiles.
- Balises Open Graph (partage sur réseaux sociaux) ; `lang` correct sur `<html>`.
- Données structurées JSON-LD adaptées : `Organization`, `LocalBusiness`, `Product`, `Article`,
  `FAQPage`, `BreadcrumbList` ; à valider avec l'outil de test des résultats enrichis de Google.

## Contenu (moteurs et assistants IA)
Répondre clairement à la question de l'internaute dès le premier paragraphe, informations
vérifiables (prix, horaires, auteur, date), pages « À propos » et « Contact » complètes,
liens internes descriptifs. La vitesse (voir `core-web-vitals`) et le mobile comptent aussi.

## Rapport `docs/audits/seo/AAAA-MM-JJ-<site>.md`
Tableau `| Page | Problème | Impact | Correction | Agent |`, puis 5 priorités.
Vous pouvez modifier vous-même `public/robots.txt`, le sitemap et le manifeste ; le reste
est délégué via l'Orchestrateur.
