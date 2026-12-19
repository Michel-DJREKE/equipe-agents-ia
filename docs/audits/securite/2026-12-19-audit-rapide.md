# Rapport d'audit de sécurité rapide

- **Date** : 2026-12-19
- **Auteur** : Expert Sécurité (Agent IA)
- **Périmètre** : Inspection en lecture seule du dépôt (configurations, scripts, workflows GitHub sous `.github/`).

---

## 1. Résumé exécutif

Cet audit de sécurité rapide a été conduit sur le dépôt afin d'évaluer la posture de sécurité globale, la présence éventuelle de secrets exposés et la robustesse des configurations et des workflows GitHub Actions. Le dépôt présente une configuration saine avec de bonnes pratiques de cloisonnement, notamment l'utilisation d'un fichier `.rooignore` robuste pour exclure les secrets, l'absence de secrets en clair dans le code versionné, et des permissions explicites (`contents: read`) limitées pour les workflows sensibles.

---

## 2. Tableau des constats et de la criticité

| ID | Constat / Vulnérabilité | Gravité | Fichier / Emplacement | Description & Exploitation potentielle | Correctif recommandé |
|:---|:---|:---|:---|:---|:---|
| **SEC-01** | **Permissions étendues dans le workflow de veille IA** | **Moyenne** | [`.github/workflows/veille-ia.yml`](.github/workflows/veille-ia.yml:13) | Le workflow dispose des permissions `contents: write` et `pull-requests: write` pour automatiser la création de PRs de veille. Si le secret `GEMINI_API_KEY` ou l'action tierce (`peter-evans/create-pull-request@v7`) venait à être compromise, un attaquant pourrait modifier le code du dépôt. | S'assurer que les actions tierces sont épinglées par empreinte de commit (SHA) plutôt que par tag de version (`@v7`), ou limiter le scope d'écriture si possible. |
| **SEC-02** | **Absence d'épinglage des actions GitHub par SHA** | **Faible** | [`.github/workflows/`](.github/workflows/) | Les workflows utilisent des tags de version (ex: `@v4`, `@v7`, `@v12`) pour les actions GitHub Actions, ce qui les expose à un risque de supply chain (empoisonnement de tag si le compte du mainteneur est compromis). | Remplacer les références de versions par les digests SHA-256 correspondants pour garantir l'immutabilité des actions exécutées. |
| **SEC-03** | **Gestion des secrets et configuration locale** | **Faible (Conforme)** | [`.rooignore`](.rooignore) / `.env` | Le fichier `.rooignore` exclut correctement les fichiers `.env`, clés privées (`*.pem`, `id_rsa*`) et `node_modules/`. Aucun secret n'a été détecté dans le code source actuel. | Maintenir la vigilance et continuer d'utiliser des outils de type Gitleaks (déjà intégré dans [`.github/workflows/audit-securite.yml`](.github/workflows/audit-securite.yml:37)). |

---

## 3. Analyse détaillée des workflows GitHub (`.github/workflows/`)

1. **`audit-securite.yml`** :
   - **Objectif** : Exécute `npm audit` et `gitleaks` (avec un historique complet `fetch-depth: 0`) chaque lundi.
   - **Permissions** : `contents: read`, `issues: write`.
   - **Sécurité** : Très bonne. Le workflow respecte le principe du moindre privilège et automatise la détection proactive des secrets oubliés et des vulnérabilités de dépendances.

2. **`audit-web.yml`** :
   - **Objectif** : Exécute Lighthouse CI sur l'URL définie dans la variable `SITE_URL`.
   - **Permissions** : `contents: read`, `issues: write`.
   - **Sécurité** : Bonne. Utilise les variables GitHub (`vars.SITE_URL`) de manière sécurisée sans exposition de secrets.

3. **`veille-ia.yml`** :
   - **Objectif** : Automatise la veille mensuelle via une API LLM et ouvre une PR de proposition.
   - **Permissions** : `contents: write`, `pull-requests: write`.
   - **Sécurité** : Nécessite des privilèges d'écriture pour soumettre la PR. Le secret `GEMINI_API_KEY` est correctement référencé via les secrets GitHub Actions.

---

## 4. Plan de correction priorisé

1. **Épinglage par SHA des actions GitHub** (Priorité : Moyenne) :
   - Mettre à jour les workflows pour utiliser les empreintes SHA des actions GitHub Actions critiques afin de se prémunir contre les attaques de la chaîne d'approvisionnement.
2. **Revue régulière des rapports d'audit automatisés** (Priorité : Basse) :
   - Consulter régulièrement les issues générées automatiquement par les workflows [`.github/workflows/audit-securite.yml`](.github/workflows/audit-securite.yml) et [`.github/workflows/audit-web.yml`](.github/workflows/audit-web.yml).
