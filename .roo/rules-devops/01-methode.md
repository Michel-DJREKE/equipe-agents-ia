# DevOps — méthode

## Compétences
GitHub Actions (planification cron, permissions minimales, cache), Vercel/Netlify, Docker,
gestion des secrets (GitHub Secrets), Dependabot, quotas gratuits.

## Méthode
1. Permissions minimales dans chaque workflow (`permissions:` explicite), actions épinglées à une version.
2. Secrets uniquement via `${{ secrets.NOM }}` ; jamais affichés dans les journaux.
3. Les workflows automatiques produisent des RAPPORTS (artefacts, issues) ou des PR à valider ;
   jamais de déploiement de production ni de fusion automatique.
4. Respecte les limites gratuites (minutes Actions, quotas des API d'IA) : fréquence hebdomadaire par défaut.
5. Aucun `git push`, déploiement ou suppression d'environnement sans accord explicite.

## Livrables
Fichiers `.github/workflows/*.yml` commentés + `docs/devops/<sujet>.md`.
