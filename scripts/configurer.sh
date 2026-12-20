#!/usr/bin/env bash
# Assistant de configuration en un clic (macOS / Linux) : extension, équipe, clés API, test.
# Lancement : double-clic sur CONFIGURER.command (macOS) ou ./scripts/configurer.sh
# Sécurité : clés saisies masquées, testées, remises à l'extension via un fichier temporaire
# (dossier personnel, droits 600) supprimé dès la fin de l'import.
set -euo pipefail

MODELE="$(cd "$(dirname "$0")/.." && pwd)"
MARQUEUR="equipe-agents-ia-temp"
DOSSIER_TEMP="$HOME/.equipe-agents-ia"
FICHIER_IMPORT="$DOSSIER_TEMP/import-temporaire.json"
if [ "$(uname)" = "Darwin" ]; then
  REGLAGES="$HOME/Library/Application Support/Code/User/settings.json"
else
  REGLAGES="${XDG_CONFIG_HOME:-$HOME/.config}/Code/User/settings.json"
fi

etape()  { printf '\n\033[36m[%s/6] %s\033[0m\n' "$1" "$2"; }
ok()     { printf '\033[32m  OK  %s\033[0m\n' "$1"; }
info()   { printf '      %s\n' "$1"; }
alerte() { printf '\033[33m  !!  %s\033[0m\n' "$1"; }
oui_non() { # $1 question, $2 défaut o|n
  local r; read -r -p "  ?   $1 $( [ "${2:-o}" = o ] && echo '(O/n)' || echo '(o/N)') " r || true
  r="${r:-${2:-o}}"; [[ "$r" =~ ^[oOyY] ]]
}
ouvrir() { if command -v open >/dev/null; then open "$1"; elif command -v xdg-open >/dev/null; then xdg-open "$1" >/dev/null 2>&1 & fi; }
copier() { if command -v pbcopy >/dev/null; then pbcopy; elif command -v wl-copy >/dev/null; then wl-copy;
           elif command -v xclip >/dev/null; then xclip -selection clipboard; else cat >/dev/null; return 1; fi; }

nettoyer() {
  rm -f "$FICHIER_IMPORT"
  if [ -f "$REGLAGES" ] && grep -q "$MARQUEUR" "$REGLAGES"; then
    grep -v "$MARQUEUR" "$REGLAGES" > "$REGLAGES.tmp" && mv "$REGLAGES.tmp" "$REGLAGES"
  fi
}
trap nettoyer EXIT

tester_zai() { # ok | invalide | reseau
  local c; c=$(curl -s -m 60 -o /dev/null -w '%{http_code}' https://api.z.ai/api/paas/v4/chat/completions \
    -H "Authorization: Bearer $1" -H 'Content-Type: application/json' \
    -d '{"model":"glm-4.7-flash","messages":[{"role":"user","content":"Reply only: OK"}],"max_tokens":20}' || true)
  case "$c" in 200|429) echo ok ;; 000|"") echo reseau ;; *) echo invalide ;; esac
}
tester_gemini() {
  local c; c=$(curl -s -m 30 -o /dev/null -w '%{http_code}' -H "x-goog-api-key: $1" \
    https://generativelanguage.googleapis.com/v1beta/models/gemini-flash-lite-latest || true)
  case "$c" in 200|429) echo ok ;; 000|"") echo reseau ;; *) echo invalide ;; esac
}
demander_cle() { # $1 nom, $2 page, $3 aide, $4 testeur ; écrit la clé dans CLE
  CLE=""
  oui_non "Configurer $1 ?" o || return 0
  info "J'ouvre la page des clés : $2"; info "$3"; ouvrir "$2"
  local essai cle
  for essai in 1 2 3; do
    read -r -s -p "  ?   Clé $1 (collez puis Entrée ; vide = passer) : " cle || true; echo
    cle="$(printf '%s' "$cle" | tr -d '[:space:]')"
    [ -z "$cle" ] && return 0
    if [[ ! "$cle" =~ ^[A-Za-z0-9._-]+$ ]]; then alerte 'Caractères inattendus : recopiez la clé.'; continue; fi
    info 'Vérification de la clé…'
    case "$($4 "$cle")" in
      ok) ok "Clé $1 valide."; CLE="$cle"; return 0 ;;
      reseau) alerte 'Pas de réponse (connexion Internet ?). Clé gardée sans vérification.'; CLE="$cle"; return 0 ;;
      *) alerte "Clé refusée par $1. Vérifiez que vous l'avez copiée en entier." ;;
    esac
  done
  alerte "$1 ignoré après 3 essais."
}

printf '\n\033[36m=== Équipe d'"'"'agents IA : configuration automatique ===\033[0m\n'

etape 1 "VS Code et l'extension"
CODE="$(command -v code || true)"
[ -z "$CODE" ] && [ -x "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" ] && \
  CODE="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
if [ -z "$CODE" ]; then
  alerte "Commande « code » introuvable. Installez VS Code (page ouverte), puis dans VS Code :"
  info "Ctrl/Cmd+Maj+P → « Shell Command: Install 'code' command in PATH », et relancez."
  ouvrir https://code.visualstudio.com/download; exit 1
fi
ok 'VS Code trouvé.'
EXT="$("$CODE" --list-extensions 2>/dev/null || true)"
if ! grep -qiE '^(ZooCodeOrganization\.zoo-code|RooVeterinaryInc\.roo-cline)$' <<<"$EXT"; then
  if oui_non "L'extension Zoo Code n'est pas installée. L'installer depuis le Marketplace VS Code ?" o; then
    "$CODE" --install-extension ZooCodeOrganization.zoo-code >/dev/null
  fi
  "$CODE" --list-extensions 2>/dev/null | grep -qi '^ZooCodeOrganization\.zoo-code$' || {
    alerte 'Extension absente : installez « Zoo Code » dans VS Code puis relancez.'; exit 1; }
fi
ok 'Extension présente.'

etape 2 'Dossier de votre projet'
read -r -p "  ?   Chemin du dossier du projet [$HOME/mon-projet-ia] : " PROJET || true
PROJET="${PROJET:-$HOME/mon-projet-ia}"; PROJET="${PROJET/#\~/$HOME}"
OPTS=()
oui_non 'Ajouter aussi les audits automatiques GitHub (sécurité, performance) ?' n && OPTS+=(--avec-github)
bash "$MODELE/scripts/installer.sh" "$PROJET" ${OPTS[@]+"${OPTS[@]}"} | tail -n 1
ok "Équipe installée dans $PROJET"

etape 3 'Clés API (gratuites) : il en faut au moins une'
info "Une clé est un mot de passe : ne la partagez jamais. Vous la créez vous-même sur le site."
demander_cle 'Z.ai (recommandé)' 'https://z.ai/manage-apikey/apikey-list' \
  'Créez un compte ou connectez-vous, puis « API Keys » → « Create a new API key » → copiez.' tester_zai
CLE_ZAI="$CLE"
demander_cle 'Google Gemini' 'https://aistudio.google.com/apikey' \
  'Connectez-vous avec Google → « Create API key » → copiez (la clé commence par AIza).' tester_gemini
CLE_GEMINI="$CLE"; CLE=""
if [ -z "$CLE_ZAI" ] && [ -z "$CLE_GEMINI" ]; then
  alerte "Aucune clé : relancez le script quand vous en aurez une (ou ajoutez-la dans ⚙️ → Providers)."; exit 1
fi

etape 4 "Préparation des réglages de l'extension"
if [ -f "$REGLAGES" ] && grep -qE '"(zoo-code|roo-cline)\.autoImportSettingsPath"' "$REGLAGES" && ! grep -q "$MARQUEUR" "$REGLAGES"; then
  alerte 'Vos réglages VS Code contiennent déjà « autoImportSettingsPath » : retirez-le puis relancez.'; exit 1
fi
PROFILS=""; COURANT=""
if [ -n "$CLE_ZAI" ]; then
  PROFILS="\"zai\":{\"apiProvider\":\"zai\",\"zaiApiKey\":\"$CLE_ZAI\",\"zaiApiLine\":\"international_api\",\"apiModelId\":\"glm-4.7-flash\",\"rateLimitSeconds\":10},\"zai-secours\":{\"apiProvider\":\"zai\",\"zaiApiKey\":\"$CLE_ZAI\",\"zaiApiLine\":\"international_api\",\"apiModelId\":\"glm-4.5-flash\",\"rateLimitSeconds\":10}"
  COURANT="zai"
fi
if [ -n "$CLE_GEMINI" ]; then
  [ -n "$PROFILS" ] && PROFILS="$PROFILS,"
  PROFILS="$PROFILS\"gemini\":{\"apiProvider\":\"gemini\",\"geminiApiKey\":\"$CLE_GEMINI\",\"apiModelId\":\"gemini-flash-lite-latest\",\"rateLimitSeconds\":5}"
  COURANT="${COURANT:-gemini}"
fi
mkdir -p "$DOSSIER_TEMP"; chmod 700 "$DOSSIER_TEMP"
( umask 077; printf '{"providerProfiles":{"currentApiConfigName":"%s","apiConfigs":{%s}},"globalSettings":{"mode":"orchestrateur","autoApprovalEnabled":true,"alwaysAllowReadOnly":true,"alwaysAllowWrite":true,"alwaysAllowSubtasks":true,"alwaysAllowModeSwitch":true,"alwaysAllowExecute":false,"codebaseIndexConfig":{"codebaseIndexEnabled":false}}}\n' \
  "$COURANT" "$PROFILS" > "$FICHIER_IMPORT" )
CLE_ZAI=""; CLE_GEMINI=""; PROFILS=""
mkdir -p "$(dirname "$REGLAGES")"; [ -f "$REGLAGES" ] || echo '{}' > "$REGLAGES"
awk -v f="$FICHIER_IMPORT" -v m="$MARQUEUR" 'BEGIN{d=0} { if (!d && index($0,"{")) { i=index($0,"{");
  print substr($0,1,i); print "  \"zoo-code.autoImportSettingsPath\": \"" f "\", // " m;
  print "  \"roo-cline.autoImportSettingsPath\": \"" f "\", // " m; r=substr($0,i+1); if (r!="") print r; d=1 } else print }' \
  "$REGLAGES" > "$REGLAGES.tmp" && mv "$REGLAGES.tmp" "$REGLAGES"
ok 'Réglages prêts : profils de modèles, mode Orchestrateur, auto-approbation (sauf commandes), indexation désactivée.'

etape 5 'Ouverture de VS Code et import des réglages'
alerte "Fermez toutes les fenêtres de VS Code (l'import se fait au démarrage)."
read -r -p '      Appuyez sur Entrée quand c'"'"'est fait ' _ || true
"$CODE" "$PROJET"
info 'Dans VS Code : répondez Oui à « Faites-vous confiance aux auteurs ? », cliquez sur l'"'"'icône'
info 'Zoo Code (ou Roo Code) à gauche et attendez la notification « Settings imported ».'
read -r -p '  ?   Appuyez sur Entrée quand la notification est apparue ' _ || true
nettoyer
ok 'Fichier temporaire contenant les clés supprimé ; les clés sont dans le coffre sécurisé de VS Code.'

etape 6 "Test de l'équipe"
TEST="Test d'installation : présente l'équipe en 3 phrases, puis demande au Secrétaire général d'ajouter la ligne « Test d'installation réussi » dans journal/JOURNAL.md. Ne fais rien d'autre."
if printf '%s' "$TEST" | copier; then info "Le message de test est copié dans le presse-papiers."; else info "Message de test à copier : $TEST"; fi
info "Dans le chat : vérifiez le mode « Orchestrateur (chef de projet) » et le profil « zai » ou « gemini »,"
info "collez le message puis Entrée. Réussi si « Test d'installation réussi » apparaît dans journal/JOURNAL.md."
info "Erreur 429 (modèle surchargé) : choisissez le profil « zai-secours » puis « Continue »."
echo; ok 'Configuration terminée. Guide complet : AGENTS-GUIDE.md'
