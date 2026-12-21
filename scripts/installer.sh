#!/usr/bin/env bash
# Installe l'équipe d'agents IA (modes, règles, skills, journal) dans un projet.
# Usage : ./scripts/installer.sh <dossier-du-projet> [--avec-github] [--forcer]
# N'écrase rien sans --forcer. Ne touche jamais au code du projet.
set -euo pipefail

SOURCE="$(cd "$(dirname "$0")/.." && pwd)"
CIBLE="${1:?Usage : ./scripts/installer.sh <dossier-du-projet> [--avec-github] [--forcer]}"
shift || true
AVEC_GITHUB=0; FORCER=0
for a in "$@"; do
  case "$a" in
    --avec-github) AVEC_GITHUB=1 ;;
    --forcer) FORCER=1 ;;
    *) echo "Option inconnue : $a" >&2; exit 1 ;;
  esac
done
mkdir -p "$CIBLE"
CIBLE="$(cd "$CIBLE" && pwd)"
[ "$CIBLE" = "$SOURCE" ] && { echo "La cible est le dépôt modèle lui-même." >&2; exit 1; }

copier() {
  local src="$1" rel="${2:-$1}"
  if [ -e "$CIBLE/$rel" ] && [ "$FORCER" -eq 0 ]; then echo "  conservé (existe déjà) : $rel"; return; fi
  mkdir -p "$(dirname "$CIBLE/$rel")"
  rm -rf "${CIBLE:?}/$rel"
  cp -R "$SOURCE/$src" "$CIBLE/$rel"
  echo "  copié : $rel"
}
creer() {
  local rel="$1" contenu="$2"
  if [ -e "$CIBLE/$rel" ]; then echo "  conservé (existe déjà) : $rel"; return; fi
  mkdir -p "$(dirname "$CIBLE/$rel")"
  printf '%s' "$contenu" > "$CIBLE/$rel"
  echo "  créé : $rel"
}

echo "Installation de l'équipe d'agents dans $CIBLE"
for f in .roomodes .roo .rooignore AGENTS-GUIDE.md; do copier "$f"; done

creer journal/JOURNAL.md $'# Journal des actions des agents\n\nFormat : `AAAA-MM-JJ HH:MM | agent | action | fichiers | validé par l\'utilisateur : oui/non`\n\n'
creer journal/DECISIONS.md $'# Décisions\n\nLes décisions les plus récentes en haut (tenu par le Secrétaire général).\n'
creer journal/TACHES.md $'# Tâches\n\nNumérotation T-01, T-02… Statuts : à faire, en cours, à valider, terminé, bloqué, annulé.\n\n| # | Tâche | Agent | Assignée le | Échéance | Statut | Origine |\n|---|---|---|---|---|---|---|\n'

for d in docs/plans docs/specs docs/backlog docs/architecture docs/adr docs/design docs/qa \
         docs/audits/securite docs/audits/performance docs/audits/seo docs/rapports docs/rapports/reunions docs/recherche \
         docs/devops propositions/veille; do
  [ -d "$CIBLE/$d" ] || { mkdir -p "$CIBLE/$d"; : > "$CIBLE/$d/.gitkeep"; }
done

if [ "$AVEC_GITHUB" -eq 1 ]; then
  for w in audit-securite.yml audit-web.yml veille-ia.yml; do
    copier "modeles/github-workflows/$w" ".github/workflows/$w"
  done
  for f in .github/dependabot.yml scripts/veille-ia.mjs; do copier "$f"; done
fi

touch "$CIBLE/.gitignore"
manquantes="$(grep -vxF -f "$CIBLE/.gitignore" "$SOURCE/.gitignore" | grep -v '^$' || true)"
if [ -n "$manquantes" ]; then
  printf '\n# Équipe d'"'"'agents IA : ne jamais versionner de secrets\n%s\n' "$manquantes" >> "$CIBLE/.gitignore"
  echo "  .gitignore complété"
fi

echo
echo "Terminé. Ouvrez le dossier dans VS Code, cliquez sur l'icône Zoo Code (ou Roo Code),"
echo "choisissez le mode 'Orchestrateur (chef de projet)' et décrivez votre projet."
