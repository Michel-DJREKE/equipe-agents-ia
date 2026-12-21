# Guide de l'équipe d'agents IA (Zoo Code, 100 % gratuit)

> ℹ️ **Extension utilisée : Zoo Code** (éditeur vérifié `ZooCodeOrganization`, gratuit, Apache 2.0),
> successeur communautaire de Roo Code, arrêté le 15 mai 2026. Zoo Code lit les mêmes fichiers
> `.roomodes`, `.roo/rules/` et `.roo/rules-<agent>/`. Roo Code peut être désactivé (pas besoin du
> script `scripts/reparer-ripgrep-roo.ps1` avec Zoo Code, qui trouve ripgrep tout seul).
> Les tests de bout en bout (délégation entre agents, skills, Gemini et Z.ai) ont été faits le
> 19/12/2026 avec **Roo Code 3.54** ; Zoo Code lit les mêmes fichiers mais n'a pas encore été testé ici.

Ce dossier est un **modèle** : copiez son contenu dans n'importe quel projet pour y installer l'équipe.
Tout fonctionne sans abonnement payant, avec l'extension open source **Zoo Code**
(VS Code, éditeur `ZooCodeOrganization`, installée en version 3.102.0).

---

## 1. L'équipe (17 agents)

| Agent | Rôle | Peut modifier |
|---|---|---|
| 🧭 Orchestrateur | Chef de projet : découpe, délègue, vérifie, synthétise, anime les réunions | `journal/`, `docs/plans/` |
| 📋 Analyste / PO | Besoins, user stories, critères d'acceptation | `docs/specs/`, `docs/backlog/` |
| 🔎 Chercheur | Benchmark de projets similaires, comparatifs, idées sourcées | `docs/recherche/` |
| 🛰️ Veilleur | **Propose** des mises à jour des agents (jamais appliquées seul) | `propositions/veille/` |
| 🧠 Prompt engineer | Améliore les agents, applique les propositions **validées** | `.roomodes`, `.roo/`, `propositions/` |
| 🏛️ Architecte | Choix techniques, architecture, ADR | `docs/architecture/`, `docs/adr/` |
| 🎨 Designer UI/UX | Parcours, écrans, charte, accessibilité | `docs/design/`, CSS, tokens |
| 🖥️ Dev front-end | Interface (React, Next.js, Tailwind…) | code front |
| ⚙️ Dev back-end | API, logique métier, auth | code serveur |
| 🗄️ Expert BDD | Schémas, migrations, requêtes, RLS | migrations, SQL |
| 🧪 Testeur QA | Plans de test, tests auto, bugs | tests, `docs/qa/` |
| 🛡️ Expert sécurité | Audit OWASP, dépendances, secrets | `docs/audits/securite/` |
| ⚡ Expert performance | Core Web Vitals, Lighthouse, bundles | `docs/audits/performance/` |
| 🔍 Expert SEO | SEO technique, métadonnées, schema.org | `docs/audits/seo/`, robots, sitemap |
| 🚀 DevOps | CI GitHub Actions, hébergement (déploiement sur accord) | `.github/`, config d'hébergement |
| ✍️ Rédacteur | README, guides, changelog | fichiers `.md` |
| 🗂️ Secrétaire général | Comptes rendus, registre des décisions, suivi des tâches, rapports, documents | `journal/`, `docs/rapports/` |

Où c'est défini :
- `.roomodes` : rôle, quand l'utiliser, droits (groupes d'outils + regex de fichiers) de chaque agent ;
- `.roo/rules/00-garde-fous.md` : règles communes à tous (sécurité, secrets, journal, quotas) ;
- `.roo/rules-<agent>/` : méthode de travail et livrables de chaque agent.

Les droits sont **réellement appliqués** par Zoo Code : si un agent essaie d'écrire hors de ses
dossiers, l'outil refuse. En plus, Zoo protège `.roomodes`, `.roo/**` et `AGENTS.md` : toute
modification de ces fichiers demande votre validation manuelle, même en mode auto-approbation.

---

## 2. Brancher des modèles gratuits (à faire une fois, par vous)

> Vous créez vous-même vos comptes et vos clés. Collez les clés **uniquement** dans les réglages
> de Zoo Code (stockage sécurisé de VS Code). Jamais dans un fichier du projet, un message ou un commit.

Dans VS Code : icône Zoo Code (barre de gauche) → ⚙️ Paramètres → **Fournisseurs** (profils de configuration).
Créez un profil par fournisseur avec le bouton **+** :

| Profil | Fournisseur dans Zoo | Où obtenir la clé (gratuit) | Modèle conseillé | Usage |
|---|---|---|---|---|
| `gemini` (principal) | Google Gemini | https://aistudio.google.com/apikey (dans un **nouveau projet**, sans facturation) | `gemini-flash-latest` (les modèles 2.5 sont fermés aux nouveaux comptes) | Orchestrateur, devs, architecte |
| `gemini-lite` (rapide) | Google Gemini (même clé) | — | `gemini-flash-lite-latest` | Secrétaire, Rédacteur, SEO, tâches simples ; secours quand Flash renvoie l'erreur 503 |
| `openrouter` | OpenRouter | https://openrouter.ai/settings/keys | `openrouter/free` ou un modèle se terminant par `:free` | Secours, second avis |
| `groq` | OpenAI Compatible (URL `https://api.groq.com/openai/v1`) | https://console.groq.com/keys | `openai/gpt-oss-120b` | À tester : chaque requête Zoo fait environ 20 000 tokens, au-dessus de la limite gratuite par minute de certains modèles Groq |
| `local` (hors ligne) | Ollama | aucune (local) | `qwen2.5-coder:3b` | Dépannage sans Internet seulement |

Astuce : Zoo mémorise le **dernier profil utilisé par agent**. Choisissez une fois le profil en bas
du panneau dans chaque mode ; par exemple `gemini` pour l'Orchestrateur et les devs, `groq` pour le
Secrétaire et le Rédacteur. Vous répartissez ainsi la consommation sur plusieurs quotas.

### ⚠️ Quota réel constaté le 19/12/2026
- **`gemini-flash-latest` (Gemini 3.8 Flash) : 20 requêtes par JOUR** sur l'offre gratuite
  (erreur 429 « generate_content_free_tier_requests, limit: 20 »). Une tâche d'équipe en consomme
  5 à 15 : ce modèle est à réserver à l'Orchestrateur pour les décisions importantes.
- Les quotas Gemini sont **par modèle** : `gemini-flash-lite-latest` a son propre compteur, plus
  large. Vérifiez vos chiffres exacts sur https://aistudio.google.com/rate-limit.
- Deuxième fournisseur gratuit conseillé : **Z.ai** (fournisseur « Z AI » dans Zoo Code, modèle
  `glm-4.7-flash`), sans carte bancaire, sans entraînement sur vos données d'après ses
  conditions ; limites par minute non publiées (à vérifier dans votre console).
- **Groq** ne convient pas : sa limite gratuite (8 000 tokens par minute) est plus petite qu'une
  seule requête d'agent (environ 20 000 tokens).
- **Ollama en local** ne convient pas non plus sur ce PC : lire 20 000 tokens de consignes sans
  carte graphique prendrait plusieurs minutes par requête.

### Limites honnêtes des offres gratuites (vérifiées en décembre 2026, elles changent souvent)
- **Gemini** : limites par minute et par jour, par projet ; remise à zéro à minuit (heure du Pacifique).
  Les modèles « preview » sont plus limités. Vos chiffres exacts sont visibles dans AI Studio.
- **OpenRouter `:free`** : environ 20 requêtes/minute et **50 requêtes/jour** sans achat de crédits
  (les échecs comptent). Une tâche Zoo peut faire 10 à 30 requêtes : c'est un secours, pas le principal.
- **Groq** : limites par modèle (ordre de grandeur : 30 requêtes/min, 1 000/jour, 8 000 tokens/min
  pour gpt-oss-120b). Une seule requête Zoo fait environ 20 000 tokens : elle peut être refusée
  d'office. Groq est donc un secours incertain avec Zoo.
- **Erreur 503 « high demand »** : Google est surchargé, ce n'est pas votre quota. Réessayez
  dans une minute ou passez sur le profil `gemini-lite`.
- **Données** : sur les offres gratuites, vos prompts et votre code **peuvent être utilisés pour
  entraîner ou améliorer les modèles** (c'est le cas de l'offre gratuite Gemini ; sur OpenRouter cela
  dépend du fournisseur du modèle). Ne mettez jamais de données clients, personnelles ou secrètes
  dans une conversation.
- **Qualité** : ces modèles sont bons mais en dessous des meilleurs modèles payants. Relisez toujours,
  surtout le code de sécurité et les migrations de base de données.
- **Ollama sur votre PC** (i5-7200U, sans carte graphique, 12 Go) : seuls les petits modèles (1,5 à 3 milliards
  de paramètres) tournent, lentement (quelques mots par seconde), et ils gèrent mal les outils de Zoo.
  À garder pour dépanner hors ligne, pas pour le travail quotidien.

En cas d'erreur **429** (quota épuisé) : changez de profil en bas du panneau et relancez.

---

## 2 bis. Rendre l'équipe plus rapide (réglages à faire une fois)

Chaque action d'un agent (lire un fichier, écrire, déléguer) est une requête complète d'environ
20 000 tokens vers le modèle : 10 à 60 secondes chacune avec l'offre gratuite. Le temps total
vient surtout de trois choses : le nombre d'actions, les attentes de votre validation et les
erreurs 503 de Google aux heures de pointe. Réglages conseillés dans Zoo Code (⚙️) :

| Où | Réglage | Valeur | Gain |
|---|---|---|---|
| Icône base de données (en bas à droite du panneau, point rouge) | Codebase Indexing | **Désactivé** | supprime l'erreur « codebase search » et les requêtes perdues (l'index demande une base Qdrant non installée) |
| MCP Servers | Enable MCP Servers | **Désactivé** (tant que vous n'utilisez aucun serveur MCP) | consignes plus courtes |
| Auto-Approve | Read (lecture) | **Activé** (dans l'espace de travail seulement) | plus d'attente à chaque lecture |
| Auto-Approve | Subtasks + Mode switch | **Activé** | l'Orchestrateur délègue sans attendre |
| Auto-Approve | Write | Activé si vous le souhaitez : chaque agent reste limité à ses dossiers, et `.roomodes`, `.roo/` demandent toujours votre accord | gros gain |
| Auto-Approve | Execute (commandes) | **Désactivé** | votre principale protection : à garder |
| Context | Open tabs / Workspace files | 5 / 50 | consignes plus courtes |
| Providers > Advanced | Enable todo list tool | Désactivé si vous voulez aller au plus vite | une requête de moins à chaque mise à jour de liste |

Et côté modèles : profil `gemini-lite` pour les agents qui rédigent (Secrétaire, Rédacteur, SEO),
`gemini` pour l'Orchestrateur et les développeurs. Zoo retient le profil choisi pour chaque mode.

N'installez pas de « skills » ni de serveurs MCP pour gagner en vitesse : ils ajoutent des
consignes, donc ralentissent. Installez-en seulement pour un besoin précis.

---

## 3. Travailler avec l'équipe

### Démarrer
1. Ouvrez votre projet dans VS Code (Fichier → Ouvrir le dossier), avec `.roomodes` et `.roo/` à sa racine.
2. Ouvrez Zoo Code, choisissez le mode **🧭 Orchestrateur** dans la liste en bas du panneau.
3. Écrivez votre demande en français. L'Orchestrateur délègue aux spécialistes : chaque délégation
   apparaît comme une sous-tâche ; à la fin, il revient avec une synthèse.

Vous pouvez aussi appeler un spécialiste directement (ex. mode 🛡️ Expert sécurité : « audite ce projet »).

### Parler à voix haute (et écouter les réponses)
- **Dicter** : cliquez dans le champ de saisie de Zoo puis appuyez sur **Win + H** (Windows) ou
  deux fois sur **Fn** (macOS). La dictée est gratuite et intégrée au système ; relisez avant
  d'envoyer.
- **Écouter** : dans les réglages de l'extension (roue dentée → Notifications), activez
  **« Enable text-to-speech »** : les réponses des agents sont lues à voix haute. Dites à
  l'Orchestrateur « j'écoute » pour qu'il réponde en phrases courtes, sans tableau.

### La salle de réunion
Écrivez ou dictez à l'Orchestrateur : `réunion : <sujet>`. Par exemple :
> réunion : faut-il passer le site ada-consulting-africa de Vite à Next.js ?

1. Il propose 2 à 4 participants ; vous en ajoutez ou en retirez.
2. Tour de table : chaque agent donne son avis, sa position (d'accord / réserves / contre) et le
   risque principal, en réagissant aux avis précédents. Vous pouvez intervenir à tout moment
   (« et le designer ? »). En réunion, aucun agent ne modifie de fichier.
3. Il présente un tableau des avis, les consensus, les désaccords et sa recommandation.
4. **Vous tranchez** : « je décide : … ».
5. Il propose des tâches numérotées (T-01, T-02…) ; vous les réassignez si besoin.
6. Le Secrétaire général consigne tout : décision dans `journal/DECISIONS.md`, tâches dans
   `journal/TACHES.md`, compte rendu complet dans `docs/rapports/reunions/`.
7. Rien ne s'exécute avant votre « go ».

| Vous dites | Effet |
|---|---|
| `réunion : <sujet>` | réunion complète |
| `réunion express : <sujet>` | un seul tour, 2 agents, synthèse courte |
| `avis de <agent> sur <sujet>` | un seul avis, sans modification |
| `je décide : …` | décision enregistrée, tâches proposées |
| `assigne <tâche> à <agent>` | tâche créée, pas encore lancée |
| `go T-03` ou `lance les tâches` | exécution |
| `où en est-on ?` | résumé des tâches |
| `T-03 terminée` / `bloquée` / `annulée` | statut mis à jour |
| `point d'avancement` | rapport dans `docs/rapports/` |

Une tâche finie passe à « à valider » ; **vous seul** la passez à « terminé ».

### Les documents de suivi
| Fichier | Contenu | Tenu par |
|---|---|---|
| `journal/JOURNAL.md` | toutes les actions des agents | tous |
| `journal/DECISIONS.md` | registre des réunions et décisions | Secrétaire |
| `journal/TACHES.md` | tâches assignées et leur statut | Secrétaire |
| `docs/rapports/` | rapports d'avancement, courriers, synthèses | Secrétaire |
| `docs/rapports/reunions/` | comptes rendus complets des réunions | Secrétaire |
| `propositions/veille/` | mises à jour des agents proposées par le Veilleur | Veilleur |

Demandez par exemple au Secrétaire : « fais le rapport d'avancement de la semaine ».

### Approbations
Par défaut, Zoo vous demande l'accord avant chaque écriture et chaque commande. Vous pouvez
activer l'auto-approbation pour la **lecture** et l'**écriture** si vous le souhaitez, mais gardez
la validation manuelle pour les **commandes** : c'est votre principale protection.

---

## 3 bis. Les skills (savoir-faire chargés à la demande)
Un skill est une fiche de méthode (`.roo/skills/<nom>/SKILL.md`). L'agent ne voit que son nom et sa
description et **ne la lit que quand la tâche le demande** : cela coûte une requête de plus
seulement quand c'est utile. Visibles dans ⚙️ → Skills (onglet avec la toque).

| Skill | Agents |
|---|---|
| `cadrage-projet`, `revue-livrables` | Orchestrateur (revue aussi : Testeur QA) |
| `user-stories-criteres` | Analyste |
| `decision-architecture` | Architecte |
| `recherche-fiable` | Chercheur, Veilleur, Architecte |
| `design-system-accessible` | Designer, Dev front |
| `front-moderne`, `core-web-vitals` | Dev front (Core Web Vitals aussi : Expert perf) |
| `api-backend-robuste` | Dev back |
| `base-de-donnees-sure` | Expert BDD |
| `strategie-tests` | Testeur QA, Dev front, Dev back |
| `audit-securite-owasp` | Expert sécurité (OWASP Top 10 : 2025) |
| `seo-technique` | Expert SEO |
| `ci-cd-github-actions` | DevOps |
| `documentation-claire` | Rédacteur, Secrétaire |
| `compte-rendu-reunion` | Secrétaire, Orchestrateur |
| `creer-skill-ou-mode` | Prompt engineer |

Ces skills ont été écrits pour ce projet, plutôt que téléchargés : un skill est une consigne que
l'agent suit, et un skill tiers peut contenir n'importe quoi. Pour en ajouter un : proposition
du Veilleur → votre accord → Prompt engineer (skill `creer-skill-ou-mode`) → tests.

## 4. Faire évoluer les agents (sans auto-modification)

Circuit obligatoire :
1. **Veilleur** (à la main, ou automatiquement chaque mois via GitHub) écrit des propositions
   dans `propositions/veille/AAAA-MM-JJ.md`.
2. **Vous** lisez et cochez `[x] Validé par l'utilisateur` pour ce que vous acceptez.
3. **Prompt engineer** : « applique les propositions validées de propositions/veille/<date>.md ».
   Zoo vous montre chaque modification de `.roomodes` ou `.roo/` et attend votre accord.

Aucun agent ne peut se modifier tout seul : le Veilleur n'a pas le droit d'écrire ailleurs que
dans `propositions/veille/`, et les fichiers des agents sont protégés par Zoo.

---

## 5. Travail en votre absence (GitHub Actions, gratuit)

Installés dans `.github/` de votre projet par l'installateur (option `-AvecGithub`, modèles
rangés dans `modeles/github-workflows/` de ce dépôt), actifs dès que le projet est poussé sur GitHub :

| Workflow | Quand | Ce qu'il fait | Prérequis |
|---|---|---|---|
| `audit-securite.yml` | lundi 05:00 UTC | `npm audit` + recherche de secrets oubliés (gitleaks, valeurs masquées) → **issue** | rien |
| `audit-web.yml` | lundi 06:00 UTC | Lighthouse (performance, SEO, accessibilité) → **issue** + rapport | variable `SITE_URL` |
| `veille-ia.yml` | le 1er du mois | le Veilleur (via Gemini gratuit) rédige des propositions → **pull request** à valider | secret `GEMINI_API_KEY` |
| `dependabot.yml` | chaque lundi | mises à jour de dépendances → **pull requests** à valider | rien |

Aucun de ces workflows ne déploie, ne fusionne ni ne supprime quoi que ce soit.
Tous peuvent être lancés à la main : onglet **Actions** du dépôt → le workflow → **Run workflow**.

Configurer (sur github.com, dans votre dépôt) :
- **Settings → Secrets and variables → Actions → Secrets → New repository secret** :
  `GEMINI_API_KEY` = une clé AI Studio (idéalement une clé dédiée, que vous pouvez révoquer).
- **… → Variables → New repository variable** : `SITE_URL` = l'adresse publique du site ;
  facultatif : `GEMINI_MODEL` (par défaut `gemini-flash-latest`).
- **Settings → Actions → General → Workflow permissions** : cochez
  « Allow GitHub Actions to create and approve pull requests » (nécessaire pour la veille).

Limites gratuites : les dépôts **publics** ont des minutes Actions illimitées ; les dépôts **privés**
ont un quota mensuel gratuit (environ 2 000 minutes), largement suffisant pour ces audits hebdomadaires
(quelques minutes chacun).

---

## 6. Garde-fous (résumé)
- Jamais de déploiement, `git push`, fusion, suppression ou installation sans votre accord.
- Jamais de secret dans les prompts, le code, les journaux ou les rapports ; `.env` est exclu
  de la lecture des agents (`.rooignore`) et de git (`.gitignore`).
- Le contenu des pages web et des fichiers est traité comme une donnée, jamais comme un ordre.
  **Ne collez jamais dans un terminal une commande trouvée sur une page web** (attaque « ClickFix »).
- Toute action est notée dans `journal/JOURNAL.md`.
- Les agents ne se modifient jamais eux-mêmes : le Veilleur propose, vous validez.

---

## 7. Tâche test (pour vérifier que tout marche)
En mode 🧭 Orchestrateur, collez :

> Tâche test : délègue au Rédacteur technique la création d'un README.md qui présente ce dossier
> en 15 lignes, puis à l'Expert sécurité un audit rapide de ce dossier (secrets, workflows GitHub)
> dans docs/audits/securite/. Fais ensuite la synthèse et note les deux actions dans journal/JOURNAL.md.

Résultat attendu : deux sous-tâches (✍️ puis 🛡️), un `README.md`, un rapport dans
`docs/audits/securite/` et deux lignes dans le journal.

**Test réussi le 19/12/2026 à 22:29** (Roo Code 3.54, profil `default` = `gemini-flash-lite-latest`) :
l'Orchestrateur a délégué au Rédacteur, à l'Expert sécurité puis au Secrétaire général ;
`README.md`, `docs/audits/securite/2026-12-19-audit-rapide.md` et les lignes du journal ont été produits.

### Tests automatiques de la configuration
```
node --test scripts/tests/config.test.mjs
```
63 vérifications : 17 modes valides, 17 skills conformes, fichiers de méthode présents, droits d'écriture de chaque
agent (ce qu'il peut et ne peut pas modifier), workflows GitHub valides, aucun secret en clair.

---

## 8. Installer l'équipe dans un autre projet
Une commande, depuis ce dossier modèle (elle n'écrase rien et ne touche pas au code du projet) :
```powershell
.\scripts\installer.ps1 -Cible "C:\chemin\vers\mon-projet" -AvecGithub
```
(macOS / Linux : `./scripts/installer.sh ~/code/mon-projet --avec-github`.)
Ouvrez ensuite le projet dans VS Code : les agents apparaissent dans Zoo Code / Roo Code. Les
clés API sont déjà enregistrées dans l'extension : rien à refaire. Si les modes n'apparaissent
pas, rechargez la fenêtre (Ctrl+Maj+P → « Developer: Reload Window »).

## Dépannage
- **Les agents continuent après « Stop »** : arrêter une sous-tâche rend la main à l'agent
  parent (souvent l'Orchestrateur), qui reprend et lance la suite. Pour tout arrêter, cliquez
  aussi sur Stop dans la tâche parente (lien « Parent task » en haut du panneau).
- **Fichiers corrompus (chaque ligne entre guillemets, accents abîmés)** : l'agent a écrit les
  fichiers avec des commandes `echo` au lieu de l'outil d'écriture. C'est désormais interdit
  par les garde-fous ; si cela arrive encore, arrêtez la tâche et faites réécrire le fichier.
- **Un lot « terminé » mais le site ne démarre pas** : lancez `npm install` puis
  `npm run build` dans le dossier du projet ; l'Orchestrateur doit exiger ce contrôle avant de
  valider un lot de code.
- **Les modes n'apparaissent pas** : vérifiez que `.roomodes` est à la racine du dossier ouvert,
  puis rechargez la fenêtre. Une erreur de syntaxe s'affiche dans une notification de Zoo.
- **Erreur 429** : quota épuisé → changez de profil de modèle. Le quota Gemini se recharge vers
  09:00 (heure de Paris) ; le message d'erreur indique le délai exact (« retry in … »).
- **Z.ai validé le 19/12/2026 22:40** (profil `zai`, International API, `glm-4.7-flash`, coût 0).
- **Erreur 429 « service may be temporarily overloaded » (Z.ai)** : le modèle gratuit
  `glm-4.7-flash` est saturé. Passez sur un profil Z.ai réglé sur `glm-4.5-flash` (gratuit,
  testé le 19/12/2026 23:15), ou attendez quelques minutes.
- **Erreur 400 « API_KEY_INVALID » (Gemini)** : la clé enregistrée n'est plus valide. Recollez une
  clé de https://aistudio.google.com/apikey dans le profil concerné, puis **Save**.
- **La tâche part en mode « Code »** (mode intégré de l'extension, hors équipe) : l'agent a demandé
  à changer de mode et l'auto-approbation « Mode » l'a accepté. Revenez sur **Orchestrateur (chef
  de projet)** ; un vrai projet se travaille dans son propre dossier (voir § 8).
- **Erreur 401 « token expired or incorrect » (Z.ai)** : 1) dans ⚙️ → Providers → profil `zai`,
  « Z AI Entrypoint » doit être **International API** (`api.z.ai/api/paas/v4`) et non
  « International Coding » (réservé au forfait payant) ; 2) si l'erreur persiste, la clé elle-même
  est refusée : créez-en une nouvelle sur z.ai (page API Keys), recollez-la sans espace, **Save**.
- **Un agent reste bloqué sur un profil qui ne marche pas** : l'extension retient le dernier profil
  utilisé **par mode**. Cliquez sur le carré Stop, choisissez le bon profil dans le sélecteur en bas
  du chat, puis **Continue / Resume**.
- **Erreur « codebase search » / indexation en rouge** : l'indexation sémantique demande un
  serveur Qdrant absent ici. Elle est désactivée (icône base de données en bas du chat) ; laissez-la
  désactivée.
- **Message indiquant que le mode ne peut pas modifier un fichier** : normal, l'agent sort de ses
  droits ; l'Orchestrateur doit déléguer au bon spécialiste.
