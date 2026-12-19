---
name: audit-securite-owasp
description: Mener un audit de sécurité d'une application web ou d'un dépôt selon l'OWASP Top 10 (édition 2025) - contrôle d'accès, configuration, chaîne d'approvisionnement, secrets, injections, authentification, en-têtes, CI. À utiliser pour tout audit ou revue de sécurité.
modeSlugs:
  - expert-securite
---

# Audit de sécurité (OWASP Top 10 : 2025)

Lecture seule : vous constatez et recommandez, vous ne corrigez pas le code.

## Grille
1. **Contrôle d'accès** : chaque route vérifie le droit sur l'objet demandé ; pas d'ID modifiable
   donnant accès aux données d'autrui ; RLS active (Supabase).
2. **Mauvaise configuration** : mode debug coupé en production, CORS restreint, en-têtes
   (`Content-Security-Policy`, `Strict-Transport-Security`, `X-Content-Type-Options`,
   `Referrer-Policy`), messages d'erreur sans détails internes.
3. **Chaîne d'approvisionnement** : `npm audit` / équivalent, dépendances abandonnées, actions
   GitHub épinglées par SHA, fichier de verrouillage présent, Dependabot actif.
4. **Cryptographie** : HTTPS partout, mots de passe hachés (argon2id ou bcrypt), aucun secret
   dans le dépôt ni dans l'historique (gitleaks).
5. **Injection** : requêtes paramétrées, échappement HTML, pas d'`eval`, commandes système sans
   concaténation d'entrée utilisateur.
6. **Conception** : limites de débit, validation côté serveur, logique métier non contournable.
7. **Authentification** : sessions sûres (cookies `HttpOnly`, `Secure`, `SameSite`), MFA possible,
   réinitialisation de mot de passe à usage unique.
8. **Intégrité** : signatures des webhooks vérifiées, pas de désérialisation non fiable, CI avec
   permissions minimales.
9. **Journalisation et alertes** : connexions et actions sensibles tracées, sans données secrètes.
10. **Conditions exceptionnelles** : erreurs gérées sans état incohérent ni fuite d'information.

## Rapport `docs/audits/securite/AAAA-MM-JJ-<sujet>.md`
Résumé (3 lignes), tableau `| ID | Constat | Gravité (critique/élevée/moyenne/faible) | Fichier:ligne | Correction |`,
plan de correction priorisé. N'affichez jamais la valeur d'un secret trouvé : chemin et type seulement.
