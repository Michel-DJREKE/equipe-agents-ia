<#
.SYNOPSIS
  Installe l'équipe d'agents IA (modes, règles, skills, journal) dans un projet.

.EXAMPLE
  .\scripts\installer.ps1 -Cible "C:\Users\moi\code\mon-projet"
  .\scripts\installer.ps1 -Cible . -AvecGithub      # ajoute aussi les audits GitHub Actions
  .\scripts\installer.ps1 -Cible . -Forcer          # remplace les fichiers d'agents existants

.NOTES
  N'écrase rien sans -Forcer. Ne touche jamais au code du projet.
#>
param(
  [Parameter(Mandatory = $true)][string]$Cible,
  [switch]$AvecGithub,
  [switch]$Forcer
)
$ErrorActionPreference = 'Stop'
$Source = Split-Path -Parent $PSScriptRoot
if (-not (Test-Path $Cible)) { New-Item -ItemType Directory -Path $Cible | Out-Null }
$Cible = (Resolve-Path $Cible).Path
if ($Cible -eq $Source) { throw "La cible est le dépôt modèle lui-même : choisissez le dossier de votre projet." }
$utf8 = New-Object System.Text.UTF8Encoding $false

function Copier-Element([string]$relatif, [string]$destination = $relatif) {
  $de = Join-Path $Source $relatif
  $vers = Join-Path $Cible $destination
  $relatif = $destination
  if ((Test-Path $vers) -and -not $Forcer) { Write-Host "  conservé (existe déjà) : $relatif" -ForegroundColor Yellow; return }
  $parent = Split-Path -Parent $vers
  if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
  if (Test-Path $de -PathType Container) {
    if (Test-Path $vers) { Remove-Item $vers -Recurse -Force }
    Copy-Item $de $vers -Recurse
  } else { Copy-Item $de $vers -Force }
  Write-Host "  copié : $relatif" -ForegroundColor Green
}

function Creer-Fichier([string]$relatif, [string]$contenu) {
  $vers = Join-Path $Cible $relatif
  if (Test-Path $vers) { Write-Host "  conservé (existe déjà) : $relatif" -ForegroundColor Yellow; return }
  $parent = Split-Path -Parent $vers
  if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
  [IO.File]::WriteAllText($vers, $contenu, $utf8)
  Write-Host "  créé : $relatif" -ForegroundColor Green
}

Write-Host "Installation de l'équipe d'agents dans $Cible"

# 1. Agents, règles, skills, guide
'.roomodes', '.roo', '.rooignore', 'AGENTS-GUIDE.md' | ForEach-Object { Copier-Element $_ }

# 2. Journal vierge propre au projet
Creer-Fichier 'journal/JOURNAL.md' "# Journal des actions des agents`n`nFormat : ``AAAA-MM-JJ HH:MM | agent | action | fichiers | validé par l'utilisateur : oui/non```n`n"
Creer-Fichier 'journal/DECISIONS.md' "# Décisions`n`nLes décisions les plus récentes en haut (tenu par le Secrétaire général).`n"
Creer-Fichier 'journal/TACHES.md' "# Tâches`n`nNumérotation T-01, T-02… Statuts : à faire, en cours, à valider, terminé, bloqué, annulé.`n`n| # | Tâche | Agent | Assignée le | Échéance | Statut | Origine |`n|---|---|---|---|---|---|---|`n"

# 3. Dossiers des livrables
'docs/plans', 'docs/specs', 'docs/backlog', 'docs/architecture', 'docs/adr', 'docs/design', 'docs/qa',
'docs/audits/securite', 'docs/audits/performance', 'docs/audits/seo', 'docs/rapports', 'docs/rapports/reunions', 'docs/recherche',
'docs/devops', 'propositions/veille' | ForEach-Object {
  $d = Join-Path $Cible $_
  if (-not (Test-Path $d)) { New-Item -ItemType Directory -Path $d -Force | Out-Null; [IO.File]::WriteAllText((Join-Path $d '.gitkeep'), '', $utf8) }
}

# 4. Option : audits automatiques GitHub Actions
if ($AvecGithub) {
  'audit-securite.yml', 'audit-web.yml', 'veille-ia.yml' | ForEach-Object {
    Copier-Element "modeles/github-workflows/$_" ".github/workflows/$_"
  }
  '.github/dependabot.yml', 'scripts/veille-ia.mjs' | ForEach-Object { Copier-Element $_ }
}

# 5. .gitignore : ajoute seulement les lignes manquantes (secrets)
$gi = Join-Path $Cible '.gitignore'
$existant = if (Test-Path $gi) { Get-Content $gi } else { @() }
$manquantes = Get-Content (Join-Path $Source '.gitignore') | Where-Object { $_ -and ($existant -notcontains $_) }
if ($manquantes) {
  $bloc = "`n# Équipe d'agents IA : ne jamais versionner de secrets`n" + ($manquantes -join "`n") + "`n"
  [IO.File]::AppendAllText($gi, $bloc, $utf8)
  Write-Host "  .gitignore complété ($($manquantes.Count) lignes)" -ForegroundColor Green
}

Write-Host ""
Write-Host "Terminé. Ouvrez le dossier dans VS Code, cliquez sur l'icône Zoo Code (ou Roo Code)," -ForegroundColor Cyan
Write-Host "choisissez le mode 'Orchestrateur (chef de projet)' et décrivez votre projet." -ForegroundColor Cyan
