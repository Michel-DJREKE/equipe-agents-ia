# Équipe d'agents IA pour VS Code — 17 spécialistes, 100 % gratuits

> **EN —** A ready-to-use team of 17 specialised AI agents (project lead, analyst, architect,
> designer, front/back/database developers, QA, security, performance, SEO, DevOps, writer,
> secretary…) for the **Zoo Code** / **Roo Code** VS Code extension. Each agent has its own role,
> method, skills and *enforced* file permissions. Works with free model tiers (Google Gemini,
> Z.ai GLM, OpenRouter). Documentation is in French; install with one command (see below).

Ce dépôt transforme VS Code en **agence numérique miniature** : vous décrivez un projet (site
web, application, plateforme, outil interne), l'**Orchestrateur** le découpe en lots et confie
chaque lot au bon spécialiste, qui suit sa propre méthode et rend un livrable vérifiable.
Vous validez les étapes importantes.

- **Gratuit** : aucun abonnement ; modèles sur offres gratuites (Gemini, Z.ai, OpenRouter).
- **Encadré** : chaque agent ne peut modifier que ses fichiers (droits appliqués par l'extension),
  aucun déploiement, suppression ou commande sans votre accord, aucun secret dans le dépôt.
- **Traçable** : journal des actions, registre des décisions, liste des tâches.
- **Configuration en un double-clic** : un assistant installe, branche vos clés et teste l'équipe.
- **Testé** : 63 tests automatiques vérifient agents, droits, skills, workflows et assistant.

---

## Sommaire
1. [L'équipe](#1-léquipe)
2. [Prérequis](#2-prérequis)
3. [Installation (5 minutes)](#3-installation-5-minutes)
4. [Démarrer un nouveau projet avec l'équipe](#4-démarrer-un-nouveau-projet-avec-léquipe)
5. [Ce que l'équipe sait faire — et ses limites](#5-ce-que-léquipe-sait-faire--et-ses-limites)
6. [Structure du dépôt](#6-structure-du-dépôt)
7. [Personnaliser](#7-personnaliser)
8. [Contribuer](#8-contribuer) · [Licence](#licence)

Guide utilisateur complet : **[AGENTS-GUIDE.md](AGENTS-GUIDE.md)** (réunions, voix, quotas,
dépannage).

---

## 1. L'équipe

| Agent | Rôle | Skills (savoir-faire chargé à la demande) |
|---|---|---|
| 🧭 Orchestrateur | Chef de projet : cadre, découpe, délègue, contrôle, synthétise, anime les réunions | `cadrage-projet`, `revue-livrables`, `compte-rendu-reunion` |
| 📋 Analyste / PO | Besoins, user stories, critères d'acceptation, priorisation | `user-stories-criteres` |
| 🔎 Chercheur | Comparatifs, benchmark, recherche sourcée | `recherche-fiable` |
| 🛰️ Veilleur | Propose des améliorations de l'équipe (jamais appliquées seul) | `recherche-fiable` |
| 🧠 Prompt engineer | Applique les améliorations **validées** aux agents | `creer-skill-ou-mode` |
| 🏛️ Architecte | Choix techniques, architecture, ADR | `decision-architecture`, `recherche-fiable` |
| 🎨 Designer UI/UX | Parcours, charte, design tokens, accessibilité | `design-system-accessible` |
| 🖥️ Dev front-end | Interfaces web (React, Next.js, Vue, Tailwind…) | `front-moderne`, `design-system-accessible`, `core-web-vitals`, `strategie-tests` |
| ⚙️ Dev back-end | API, logique métier, authentification | `api-backend-robuste`, `strategie-tests` |
| 🗄️ Expert BDD | Schémas, migrations, requêtes, sécurité des lignes (RLS) | `base-de-donnees-sure` |
| 🧪 Testeur QA | Plans de test, tests automatisés (Playwright…), recette | `strategie-tests`, `revue-livrables` |
| 🛡️ Expert sécurité | Audit OWASP Top 10 : 2025, dépendances, secrets | `audit-securite-owasp` |
| ⚡ Expert performance | Core Web Vitals, Lighthouse, poids des pages | `core-web-vitals` |
| 🔍 Expert SEO | SEO technique, données structurées, sitemap | `seo-technique` |
| 🚀 DevOps | CI/CD GitHub Actions, hébergement (déploiement sur accord) | `ci-cd-github-actions` |
| ✍️ Rédacteur | README, guides, documentation | `documentation-claire` |
| 🗂️ Secrétaire général | Comptes rendus, décisions, tâches, rapports | `compte-rendu-reunion`, `documentation-claire` |

---

## 2. Prérequis

| Outil | Pourquoi | Lien |
|---|---|---|
| **VS Code** | L'éditeur | https://code.visualstudio.com |
| **Zoo Code** (recommandé) ou **Roo Code** | L'extension qui fait tourner les agents | Marketplace VS Code : `ZooCodeOrganization.zoo-code` (ou `RooVeterinaryInc.roo-cline`) |
| **Git** | Récupérer ce dépôt | https://git-scm.com |
| **Node.js 18+** *(facultatif)* | Lancer les tests de configuration | https://nodejs.org |
| **Au moins une clé API gratuite** | Le « cerveau » des agents | voir ci-dessous |

> ℹ️ **Roo Code** a cessé son développement le 15 mai 2026 ; **Zoo Code** est son successeur
> communautaire et lit exactement les mêmes fichiers (`.roomodes`, `.roo/`). Les tests de bout en
> bout de ce dépôt ont été faits avec Roo Code 3.54 (décembre 2026).

**Fournisseurs gratuits conseillés** (vous créez vous-même vos comptes et vos clés ; une seule
clé suffit pour commencer, deux évitent d'être bloqué quand un quota est atteint) :

| Profil (nom libre) | Fournisseur dans l'extension | Où créer la clé | Modèle | Remarque |
|---|---|---|---|---|
| `zai` | **Z AI**, *Entrypoint* **International API** | https://z.ai | `glm-4.7-flash` | Gratuit. Surtout pas « International Coding » (forfait payant → erreur 401) |
| `zai-secours` | **Z AI**, *Entrypoint* **International API** (même clé) | — | `glm-4.5-flash` | Gratuit ; quand `glm-4.7-flash` est surchargé (erreur 429) |
| `gemini` | **Google Gemini** | https://aistudio.google.com/apikey | `gemini-flash-lite-latest` | Gratuit ; évitez `gemini-flash-latest` (~20 requêtes/jour) et les modèles `pro` (payants) |
| `openrouter` | **OpenRouter** | https://openrouter.ai/settings/keys | un modèle finissant par `:free` | ~50 requêtes/jour gratuites |

### Créer ses clés pas à pas
Une clé API est un mot de passe qui permet à l'extension d'utiliser un modèle d'IA en votre nom.
**Ne la partagez jamais** (ni dans un fichier du projet, ni dans un message, ni dans le chat des
agents) ; si elle a fuité, supprimez-la sur le site du fournisseur et créez-en une autre.

- **Z.ai (GLM)** : créez un compte sur https://z.ai → ouvrez la plateforme API (menu du compte)
  → page **API Keys** → **Create a new API key** → copiez la clé (elle ne sera plus affichée en
  entier). Aucune carte bancaire n'est nécessaire pour les modèles `-flash`.
- **Google Gemini** : connectez-vous avec un compte Google sur https://aistudio.google.com/apikey
  → **Create API key** (acceptez la création d'un projet si on vous le propose) → copiez la clé
  (elle commence par `AIza`). N'activez pas la facturation si vous voulez rester gratuit.
- **OpenRouter** : créez un compte sur https://openrouter.ai → **Keys** → **Create Key** → copiez.
  Dans l'extension, cherchez « free » dans la liste des modèles.

Les interfaces de ces sites changent de temps en temps : si un bouton porte un autre nom,
cherchez la rubrique « API Keys » ou « Clés API ».

⚠️ Les offres gratuites ont des **quotas** et certains fournisseurs peuvent utiliser vos
échanges pour entraîner leurs modèles : n'y mettez pas de données confidentielles. Une tâche
d'équipe consomme 5 à 15 requêtes d'environ 20 000 tokens chacune.

---

## 3. Installation (5 minutes)

### ⚡ La voie rapide : un double-clic
1. Installez **VS Code**, puis téléchargez ce dépôt (**Code → Download ZIP**, décompressez) ou
   clonez-le.
2. Double-cliquez sur **`CONFIGURER.cmd`** (Windows) ou **`CONFIGURER.command`** (macOS ; sous
   Linux : `bash scripts/configurer.sh`).
3. Laissez-vous guider. L'assistant :
   - installe l'extension **Zoo Code** si elle manque (avec votre accord) ;
   - installe l'équipe dans le dossier de projet de votre choix ;
   - **ouvre les pages où créer vos clés** Z.ai et Gemini ; vous créez la clé, la collez
     (saisie masquée) et il **vérifie qu'elle fonctionne** ;
   - règle tout dans l'extension : profils `zai`, `zai-secours`, `gemini`, mode Orchestrateur,
     auto-approbation (sauf les commandes), indexation désactivée ;
   - ouvre VS Code sur votre projet et copie un **message de test** à coller dans le chat.

> 🔐 Les clés transitent par un fichier temporaire de votre dossier personnel, **supprimé dès que
> l'extension les a importées** dans le coffre sécurisé de VS Code ; elles ne sont jamais
> écrites dans le projet. Windows peut afficher « Windows a protégé votre ordinateur » pour un
> script téléchargé : *Informations complémentaires → Exécuter quand même*, après avoir lu le
> script si vous le souhaitez (`scripts/configurer.ps1`). Sur macOS, si le fichier est bloqué :
> clic droit sur `CONFIGURER.command` → **Ouvrir**.

Vous préférez tout faire à la main ? Suivez les étapes 1 à 4 ci-dessous.

### Étape 1 — Récupérer le modèle (une seule fois)
```bash
git clone https://github.com/Michel-DJREKE/equipe-agents-ia.git
cd equipe-agents-ia
```
**Sans Git** : sur la page GitHub du dépôt, bouton vert **Code → Download ZIP**, puis
décompressez le dossier. Vous pouvez aussi cliquer sur **« Use this template »** pour créer
votre propre copie sur GitHub.

### Étape 2 — Installer l'extension et brancher un modèle (une seule fois)
1. VS Code → Extensions (`Ctrl+Maj+X`) → installez **Zoo Code**.
2. Cliquez sur l'icône de l'extension dans la barre de gauche → ⚙️ (Settings) → **Providers**.
3. Un profil `default` existe déjà : choisissez son **API Provider**, collez **votre** clé dans
   le champ « API Key », choisissez le modèle (tableau ci-dessus) → **Save**.
4. Pour un deuxième fournisseur : bouton **+** à côté de « Configuration Profile », donnez un nom
   (ex. `zai`), puis même chose → **Save**.
5. Les clés restent dans le stockage sécurisé de VS Code, jamais dans les fichiers du projet.
6. Réglages conseillés (vitesse et économie de quota) : désactivez **Codebase Indexing**
   (icône base de données sous le chat) ; dans **Auto-approve**, cochez Read, Write, Subtasks et
   Mode ; laissez **Execute** décoché (les agents vous demanderont avant toute commande).
7. **Vérifiez la clé** : revenez au chat, écrivez « Bonjour, réponds en une phrase » et envoyez.
   Une réponse = c'est branché. Une erreur 401/400 = clé ou *Entrypoint* incorrect (voir
   [Dépannage](AGENTS-GUIDE.md#dépannage)).

### Étape 3 — Installer l'équipe dans votre projet
Ouvrez un terminal **dans le dossier du modèle** (`equipe-agents-ia`), puis :

**Windows (PowerShell)**
```powershell
.\scripts\installer.ps1 -Cible "C:\chemin\vers\mon-projet" -AvecGithub
```
**macOS / Linux**
```bash
./scripts/installer.sh ~/chemin/vers/mon-projet --avec-github
```
Le script copie les agents (`.roomodes`), leurs règles et skills (`.roo/`), le guide, crée un
journal vierge et les dossiers de livrables, complète le `.gitignore`, et — avec l'option
GitHub — ajoute les audits automatiques. **Il n'écrase aucun fichier existant** (option
`-Forcer` / `--forcer` pour mettre à jour les agents) et ne touche jamais à votre code.

> Si PowerShell refuse d'exécuter le script : `powershell -ExecutionPolicy Bypass -File .\scripts\installer.ps1 -Cible ...`

### Étape 4 — Vérifier (facultatif)
```bash
npm install
npm test
```
Résultat attendu : `# fail 0` (63 tests ; celui du script bash est ignoré si bash est absent).

---

## 4. Démarrer un nouveau projet avec l'équipe

Les agents **ne se lancent pas avec « Run Code »** et n'ont rien à importer : ils sont lus
automatiquement par l'extension dès que le dossier du projet contient `.roomodes` et `.roo/`.

1. Créez le dossier du projet (ou prenez un projet existant) et lancez l'installateur
   (étape 3) — une seule fois par projet.
2. **Fichier → Ouvrir le dossier…** dans VS Code.
3. Cliquez sur l'icône **Zoo Code** (barre de gauche).
4. En bas du chat, choisissez le mode **🧭 Orchestrateur (chef de projet)** et votre profil de
   modèle (ex. `zai`). ⚠️ La liste contient aussi les modes intégrés de l'extension (*Code*,
   *Architect*, *Ask*, *Debug*, *Orchestrator* en anglais) : ce ne sont **pas** les agents de
   l'équipe. Les nôtres ont un nom en français, comme « Orchestrateur (chef de projet) ».
5. Décrivez votre projet, par exemple :
   > Nouveau projet : une application web de prise de rendez-vous pour un salon de coiffure à
   > Abidjan. Public : clients sur mobile. Contraintes : gratuit à héberger, en français,
   > paiement plus tard. Cadre le projet, propose le plan et attends mon accord avant de coder.
6. L'Orchestrateur pose au plus 3 questions, écrit le plan dans `docs/plans/`, puis délègue
   (Analyste → Architecte → Designer → BDD → Back → Front → QA → audits → DevOps) et vous
   présente une synthèse à chaque étape importante.

**Autres façons de travailler**
- Parler directement à un spécialiste : choisissez son mode (ex. 🛡️ Expert sécurité) et
  demandez un audit.
- **Réunion** : écrivez `réunion : <sujet>` à l'Orchestrateur ; 2 à 4 agents donnent leur avis,
  vous décidez, le Secrétaire consigne la décision et les tâches dans `journal/`.
- **À la voix** : `Win + H` (dictée Windows) dans la zone de saisie.
- **Quand un modèle bloque** (quota, erreur 429/401) : cliquez sur Stop, changez de profil dans
  le sélecteur en bas du chat, puis **Continue**. L'extension retient le profil choisi pour
  chaque agent.

---

## 5. Ce que l'équipe sait faire — et ses limites

**Elle sait** produire des sites et applications web (front, back, base de données), des
prototypes d'applications mobiles (React Native / Expo, PWA), des API, des audits (sécurité,
performance, SEO), des documents (spécifications, architecture, guides, comptes rendus), et
coordonner ces travaux entre spécialistes.

**Soyons honnêtes sur les limites :**
- Les modèles gratuits sont plus petits que les meilleurs modèles payants : ils se trompent
  parfois, surtout sur de gros projets. **Relisez les livrables** et testez avant de publier.
- **Retour d'expérience réel (décembre 2026, site vitrine 3D Next.js + Three.js)** : avec
  `glm-4.7-flash`, l'équipe a bien cadré le projet (architecture, ADR, plan en 6 lots, charte
  graphique), mais le code produit en 2 jours ne démarrait pas et a dû être réécrit. Conseil :
  gardez les modèles gratuits pour le cadrage, la documentation, les audits et les petites
  tâches de code ; pour un développement complexe, utilisez un modèle plus puissant sur les
  profils des développeurs, ou faites relire et compléter le code par un humain.
- Les quotas gratuits s'épuisent : alternez les profils, découpez les gros projets.
- Les agents ne publient pas sur les stores, ne paient rien, ne créent pas de comptes et ne
  déploient pas sans votre accord explicite.
- La qualité dépend du brief : but, public, contraintes et exemples améliorent nettement le résultat.

---

## 6. Structure du dépôt

```
.roomodes                  Les 17 agents : rôle, quand les utiliser, droits (regex de fichiers)
.roo/rules/                Garde-fous communs (secrets, actions interdites, journal, quotas)
.roo/rules-<agent>/        Méthode et livrables de chaque agent
.roo/skills/<skill>/       17 skills métier (SKILL.md, chargés à la demande)
.rooignore                 Fichiers que les agents ne lisent jamais (.env, clés…)
AGENTS-GUIDE.md            Guide utilisateur complet
journal/                   JOURNAL (actions), DECISIONS, TACHES
docs/                      Livrables : plans, specs, architecture, design, qa, audits, rapports
propositions/veille/       Propositions d'amélioration du Veilleur (à valider)
CONFIGURER.cmd|.command    Assistant de configuration en un double-clic (Windows / macOS)
scripts/configurer.ps1|.sh Code de l'assistant (extension, équipe, clés, réglages, test)
scripts/installer.ps1|.sh  Installe l'équipe dans un projet
scripts/tests/             Tests de la configuration (node --test)
scripts/veille-ia.mjs      Veille mensuelle automatique (GitHub Actions + Gemini)
modeles/github-workflows/  Audits programmés (sécurité, Lighthouse, veille), installés dans .github/workflows/
.github/dependabot.yml     Mises à jour automatiques des dépendances
```

Les fichiers `journal/` et `docs/audits/securite/2026-12-19-audit-rapide.md` de ce dépôt sont
des **exemples réels** produits par l'équipe lors des tests ; l'installateur crée un journal
vierge dans votre projet.

---

## 7. Personnaliser

- **Modifier un agent** : `.roomodes` (rôle, droits) et `.roo/rules-<agent>/01-methode.md`.
- **Ajouter un skill** : `.roo/skills/<nom>/SKILL.md` avec un en-tête `name` (identique au
  dossier), `description` (quoi + quand) et `modeSlugs` (agents concernés).
- **Circuit recommandé** : le Veilleur propose → vous validez → le Prompt engineer applique →
  `node --test scripts/tests/config.test.mjs` doit rester vert. Les agents ne se modifient
  jamais eux-mêmes sans votre accord (l'extension protège `.roomodes` et `.roo/`).
- **Tests automatiques de ce dépôt sur GitHub** (facultatif) : copiez
  `modeles/github-workflows/tests.yml` dans `.github/workflows/` de votre copie.
- **Audits GitHub** (facultatif) : dans les réglages du dépôt GitHub, ajoutez la variable
  `SITE_URL` (audit Lighthouse) et le secret `GEMINI_API_KEY` (veille mensuelle).

---

## 8. Contribuer

Les contributions sont bienvenues : nouveaux skills, amélioration des méthodes, traductions,
retours d'expérience avec d'autres modèles gratuits. Voir **[CONTRIBUTING.md](CONTRIBUTING.md)**.
Avant toute pull request : `node --test scripts/tests/config.test.mjs` doit passer, et aucune
clé ni donnée personnelle ne doit apparaître dans les fichiers.

## Licence

[MIT](LICENSE) — libre d'utilisation, de modification et de redistribution, y compris
commerciale, avec conservation de la mention de licence.
