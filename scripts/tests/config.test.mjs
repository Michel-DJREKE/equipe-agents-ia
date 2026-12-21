// Tests de la configuration de l'équipe d'agents (Zoo Code / Roo Code).
// Lancer depuis la racine du dépôt :  node --test scripts/tests/config.test.mjs
// Dépendance : le paquet npm "yaml" (npm i -D yaml, ou installé dans un dossier parent).
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { execFileSync } from "node:child_process";
import { createRequire } from "node:module";

const require = createRequire(import.meta.url);
const YAML = require("yaml");
const racine = path.resolve(path.dirname(new URL(import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, "$1")), "..", "..");
const lire = (p) => fs.readFileSync(path.join(racine, p), "utf8");

const GROUPES = new Set(["read", "edit", "browser", "command", "mcp", "modes"]);
const modes = YAML.parse(lire(".roomodes")).customModes;
const regles = Object.fromEntries(
  modes.map((m) => [
    m.slug,
    m.groups.filter((g) => typeof g !== "string" && g[0] === "edit").map((g) => new RegExp(g[1].fileRegex)),
  ]),
);
const peutEcrire = (slug, fichier) =>
  regles[slug].some((r) => r.test(fichier) || r.test(fichier.replace(/\//g, "\\")));

test(".roomodes : 17 modes valides, slugs uniques", () => {
  assert.equal(modes.length, 17);
  const vus = new Set();
  for (const m of modes) {
    assert.match(m.slug, /^[a-zA-Z0-9-]+$/, m.slug);
    assert.ok(!vus.has(m.slug), `doublon ${m.slug}`);
    vus.add(m.slug);
    assert.ok(m.name && m.roleDefinition && m.whenToUse, `champs manquants : ${m.slug}`);
    for (const g of m.groups) assert.ok(GROUPES.has(typeof g === "string" ? g : g[0]), `${m.slug} : groupe inconnu`);
  }
});

test("chaque agent a son fichier de méthode", () => {
  for (const m of modes) {
    const f = path.join(racine, ".roo", `rules-${m.slug}`, "01-methode.md");
    assert.ok(fs.existsSync(f), `manquant : ${f}`);
  }
  assert.ok(fs.existsSync(path.join(racine, ".roo", "rules", "00-garde-fous.md")));
  assert.ok(fs.existsSync(path.join(racine, ".roo", "rules-orchestrateur", "02-salle-de-reunion.md")));
});

test("seul le prompt-engineer peut modifier .roomodes", () => {
  for (const m of modes) {
    if (peutEcrire(m.slug, ".roomodes")) assert.equal(m.slug, "prompt-engineer");
  }
});

// [agent, fichier, autorisé ?]
const CAS = [
  ["orchestrateur", "journal/JOURNAL.md", true],
  ["orchestrateur", "docs/plans/plan.md", true],
  ["orchestrateur", "src/app.ts", false],
  ["veilleur", "propositions/veille/2026-12.md", true],
  ["veilleur", ".roomodes", false],
  ["veilleur", ".roo/rules/00-garde-fous.md", false],
  ["prompt-engineer", ".roomodes", true],
  ["prompt-engineer", ".roo/rules-dev-front/01-methode.md", true],
  ["prompt-engineer", "src/x.ts", false],
  ["dev-front", "src/App.tsx", true],
  ["dev-front", ".github/workflows/a.yml", false],
  ["dev-back", "src/server/api.ts", true],
  ["devops", ".github/workflows/audit-securite.yml", true],
  ["devops", ".env", false],
  ["devops", ".env.example", true],
  ["testeur-qa", "src/a.test.ts", true],
  ["testeur-qa", "src/a.ts", false],
  ["expert-securite", "docs/audits/securite/rapport.md", true],
  ["expert-securite", "src/a.ts", false],
  ["expert-seo", "public/robots.txt", true],
  ["expert-bdd", "supabase/migrations/1.sql", true],
  ["expert-bdd", "src/a.ts", false],
  ["secretaire", "journal/DECISIONS.md", true],
  ["secretaire", "docs/rapports/2026-12.md", true],
  ["secretaire", "src/a.ts", false],
  ["redacteur", "README.md", true],
  ["redacteur", "src/a.ts", false],
  // Projet web complet (Next.js, Vite…) : le dev front écrit aussi la configuration
  ["dev-front", "package.json", true],
  ["dev-front", "tsconfig.json", true],
  ["dev-front", "next.config.mjs", true],
  ["dev-front", "tailwind.config.ts", true],
  ["dev-front", "postcss.config.mjs", true],
  ["dev-front", ".eslintrc.json", true],
  ["dev-front", "types/data.ts", true],
  ["dev-front", "app/api/contact/route.ts", true],
  ["dev-front", ".env", false],
  ["dev-front", ".env.local", false],
  ["dev-front", ".roomodes", false],
  ["dev-front", ".roo/rules/00-garde-fous.md", false],
  ["dev-front", "journal/JOURNAL.md", false],
  ["dev-back", "app/api/contact/route.ts", true],
  ["dev-back", "package.json", true],
  ["dev-back", "lib/mailer.ts", true],
  ["dev-back", "requirements.txt", true],
  ["dev-back", ".env", false],
  ["dev-back", ".github/workflows/a.yml", false],
  ["testeur-qa", "playwright.config.ts", true],
  ["testeur-qa", "package.json", false],
  ["devops", "package.json", true],
  ["designer", "package.json", false],
];
for (const [agent, fichier, attendu] of CAS) {
  test(`droits : ${agent} ${attendu ? "peut" : "ne peut pas"} modifier ${fichier}`, () => {
    assert.equal(peutEcrire(agent, fichier), attendu);
  });
}

test("workflows GitHub : YAML valide, permissions explicites", () => {
  const dir = path.join(racine, "modeles", "github-workflows");
  const fichiers = fs.readdirSync(dir).filter((f) => f.endsWith(".yml"));
  assert.ok(fichiers.length >= 3);
  for (const f of fichiers) {
    const w = YAML.parse(fs.readFileSync(path.join(dir, f), "utf8"));
    assert.ok(w.on && w.jobs, `${f} : on/jobs manquants`);
    assert.ok(w.permissions, `${f} : permissions non déclarées`);
  }
  YAML.parse(lire(".github/dependabot.yml"));
});

test("aucun secret en clair dans le dépôt", () => {
  const motifs = [/AIza[0-9A-Za-z_-]{35}/, /sk-or-v1-[0-9a-f]{20,}/, /gsk_[0-9A-Za-z]{20,}/, /ghp_[0-9A-Za-z]{30,}/];
  const parcourir = (d) =>
    fs.readdirSync(d, { withFileTypes: true }).flatMap((e) =>
      [".git", "node_modules"].includes(e.name) ? [] : e.isDirectory() ? parcourir(path.join(d, e.name)) : [path.join(d, e.name)],
    );
  for (const f of parcourir(racine)) {
    const t = fs.readFileSync(f, "utf8");
    for (const m of motifs) assert.ok(!m.test(t), `secret possible dans ${f}`);
  }
});

test("scripts : syntaxe JavaScript valide", () => {
  execFileSync(process.execPath, ["--check", path.join(racine, "scripts", "veille-ia.mjs")]);
});

test(".gitignore et .rooignore protègent les secrets", () => {
  assert.match(lire(".gitignore"), /^\.env\*?$/m);
  assert.match(lire(".rooignore"), /\.env/);
});

// Skills : mêmes règles que celles appliquées par Roo/Zoo Code au chargement
// (nom = dossier, nom valide, description 1-1024 caractères, modes existants).
test("skills : format valide et chaque agent en a au moins un", () => {
  const dir = path.join(racine, ".roo", "skills");
  const slugs = new Set(modes.map((m) => m.slug));
  const couverts = new Set();
  const noms = fs.readdirSync(dir, { withFileTypes: true }).filter((e) => e.isDirectory()).map((e) => e.name);
  assert.ok(noms.length >= 15, `seulement ${noms.length} skills`);
  for (const nom of noms) {
    const texte = fs.readFileSync(path.join(dir, nom, "SKILL.md"), "utf8");
    const m = texte.match(/^---\r?\n([\s\S]*?)\r?\n---\r?\n([\s\S]*)$/);
    assert.ok(m, `${nom} : en-tête YAML absent`);
    const meta = YAML.parse(m[1]);
    assert.equal(meta.name, nom, `${nom} : name différent du dossier`);
    assert.match(nom, /^[a-z0-9]+(-[a-z0-9]+)*$/, `${nom} : nom invalide`);
    assert.ok(nom.length <= 64);
    const d = (meta.description || "").trim();
    assert.ok(d.length >= 1 && d.length <= 1024, `${nom} : description de ${d.length} caractères`);
    assert.ok(Array.isArray(meta.modeSlugs) && meta.modeSlugs.length > 0, `${nom} : modeSlugs manquant`);
    for (const s of meta.modeSlugs) {
      assert.ok(slugs.has(s), `${nom} : mode inconnu ${s}`);
      couverts.add(s);
    }
    assert.ok(m[2].split("\n").length <= 90, `${nom} : corps trop long pour les quotas gratuits`);
  }
  for (const s of slugs) assert.ok(couverts.has(s), `aucun skill pour ${s}`);
});

test("assistant de configuration : lanceurs et scripts présents, réglages sûrs", () => {
  for (const f of ["CONFIGURER.cmd", "CONFIGURER.command", "scripts/configurer.ps1", "scripts/configurer.sh"]) {
    assert.ok(fs.existsSync(path.join(racine, f)), `${f} manquant`);
  }
  const ps1 = fs.readFileSync(path.join(racine, "scripts/configurer.ps1"));
  assert.deepEqual([...ps1.subarray(0, 3)], [0xef, 0xbb, 0xbf], "configurer.ps1 doit être en UTF-8 avec BOM (PowerShell 5.1)");
  assert.match(lire("CONFIGURER.cmd"), /scripts\\configurer\.ps1/);
  assert.match(lire("CONFIGURER.command"), /scripts\/configurer\.sh/);
  for (const f of ["scripts/configurer.ps1", "scripts/configurer.sh"]) {
    const t = lire(f);
    assert.match(t, /alwaysAllowExecute["\\]*\s*[=:]\s*\\?"?\$?false/i, `${f} : les commandes doivent rester soumises à accord`);
    assert.match(t, /international_api/, `${f} : Z.ai doit utiliser l'International API (gratuite)`);
    assert.match(t, /autoImportSettingsPath/, `${f} : import automatique attendu`);
    assert.match(t, /equipe-agents-ia-temp/, `${f} : le réglage temporaire doit être marqué pour être retiré`);
    assert.doesNotMatch(t, /gemini-[\w.-]*pro|international_coding/i, `${f} : aucun modèle ou forfait payant`);
  }
});

test("assistant de configuration : script bash syntaxiquement valide", (t) => {
  try { execFileSync("bash", ["--version"], { stdio: "ignore" }); } catch { return t.skip("bash absent"); }
  execFileSync("bash", ["-n", path.join(racine, "scripts/configurer.sh")]);
});

test("garde-fous : pas d'écriture de fichiers par commande, pas de modes intégrés", () => {
  assert.match(lire(".roo/rules/00-garde-fous.md"), /jamais par une commande/);
  assert.match(lire(".roo/rules-orchestrateur/01-methode.md"), /jamais aux modes intégrés/);
});

test("méthode : un lot de code n'est validé que si le projet se construit", () => {
  assert.match(lire(".roo/rules-orchestrateur/01-methode.md"), /npm run build/);
  assert.match(lire(".roo/rules-dev-front/01-methode.md"), /package\.json/);
});

test("salle de réunion : voix, décision de l'utilisateur, tâches numérotées, registre", () => {
  const salle = lire(".roo/rules-orchestrateur/02-salle-de-reunion.md");
  for (const m of [/Win\+H/, /synthèse vocale/, /NE MODIFIE AUCUN FICHIER/, /l'utilisateur tranche/,
    /go/, /DECISIONS\.md/, /TACHES\.md/, /docs\/rapports\/reunions/]) assert.match(salle, m);
  const skill = lire(".roo/skills/compte-rendu-reunion/SKILL.md");
  assert.match(skill, /T-xx/);
  assert.match(skill, /à valider/);
  assert.match(lire("journal/TACHES.md"), /\| # \| Tâche \| Agent \| Assignée le \| Échéance \| Statut \| Origine \|/);
  assert.match(lire(".roomodes"), /docs\[\\\\\/\]rapports/);
});
