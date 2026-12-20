# Assistant de configuration en un clic (Windows) : extension, équipe, clés API, test.
# Lancement : double-clic sur CONFIGURER.cmd à la racine du dépôt.
# Sécurité : les clés sont saisies masquées, testées, puis remises à l'extension via un fichier
# temporaire (dossier personnel, hors du projet) supprimé dès la fin de l'import.

param([string]$Projet = '', [switch]$SansLancer)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$Modele = Split-Path -Parent $PSScriptRoot
$Marqueur = 'equipe-agents-ia-temp'
$DossierTemp = Join-Path $env:LOCALAPPDATA 'equipe-agents-ia'
$FichierImport = Join-Path $DossierTemp 'import-temporaire.json'
$Reglages = Join-Path $env:APPDATA 'Code\User\settings.json'

function Etape($n, $texte) { Write-Host ''; Write-Host "[$n/6] $texte" -ForegroundColor Cyan }
function Ok($texte) { Write-Host "  OK  $texte" -ForegroundColor Green }
function Info($texte) { Write-Host "      $texte" }
function Alerte($texte) { Write-Host "  !!  $texte" -ForegroundColor Yellow }
function Question($texte, $defaut) {
    $r = Read-Host "  ?   $texte$(if ($defaut) { " [$defaut]" })"
    if ([string]::IsNullOrWhiteSpace($r)) { $defaut } else { $r.Trim() }
}
function OuiNon($texte, $defautOui = $true) {
    $r = Question "$texte $(if ($defautOui) { '(O/n)' } else { '(o/N)' })" ''
    if ($r -eq '') { return $defautOui }
    return $r -match '^[oOyY]'
}
function Lire-Cle($texte) {
    $s = Read-Host "  ?   $texte (collez avec clic droit, puis Entrée ; vide = passer)" -AsSecureString
    $b = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($s)
    try { ([Runtime.InteropServices.Marshal]::PtrToStringBSTR($b)).Trim() }
    finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($b) }
}
function Code-Statut($erreur) {
    try { [int]$erreur.Exception.Response.StatusCode } catch { 0 }
}

# Renvoie 'ok', 'invalide' ou 'reseau'.
function Tester-Zai($cle) {
    $corps = '{"model":"glm-4.7-flash","messages":[{"role":"user","content":"Reply only: OK"}],"max_tokens":20}'
    try {
        Invoke-RestMethod -Method Post -Uri 'https://api.z.ai/api/paas/v4/chat/completions' -TimeoutSec 60 `
            -Headers @{ Authorization = "Bearer $cle" } -ContentType 'application/json' -Body $corps | Out-Null
        'ok'
    } catch {
        switch (Code-Statut $_) { 429 { 'ok' } 401 { 'invalide' } 403 { 'invalide' } 0 { 'reseau' } default { 'invalide' } }
    }
}
function Tester-Gemini($cle) {
    try {
        Invoke-RestMethod -Uri 'https://generativelanguage.googleapis.com/v1beta/models/gemini-flash-lite-latest' `
            -Headers @{ 'x-goog-api-key' = $cle } -TimeoutSec 30 | Out-Null
        'ok'
    } catch {
        switch (Code-Statut $_) { 429 { 'ok' } 0 { 'reseau' } default { 'invalide' } }
    }
}

function Demander-Cle($nom, $page, $aide, $testeur) {
    if (-not (OuiNon "Configurer $nom ?")) { return $null }
    Info "J'ouvre la page des clés : $page"
    foreach ($ligne in $aide) { Info $ligne }
    Start-Process $page
    for ($essai = 1; $essai -le 3; $essai++) {
        $cle = Lire-Cle "Clé $nom"
        if (-not $cle) { return $null }
        Info 'Vérification de la clé…'
        switch (& $testeur $cle) {
            'ok' { Ok "Clé $nom valide."; return $cle }
            'reseau' { Alerte 'Pas de réponse (connexion Internet ?). Clé gardée sans vérification.'; return $cle }
            default { Alerte "Clé refusée par $nom. Vérifiez que vous l'avez copiée en entier." }
        }
    }
    Alerte "$nom ignoré après 3 essais."
    $null
}

function Trouver-Code {
    $c = Get-Command code.cmd -ErrorAction SilentlyContinue
    if ($c) { return $c.Source }
    foreach ($p in "$env:LOCALAPPDATA\Programs\Microsoft VS Code\bin\code.cmd",
                   "$env:ProgramFiles\Microsoft VS Code\bin\code.cmd") {
        if (Test-Path $p) { return $p }
    }
    $null
}

function Retirer-Reglage-Temporaire {
    if (Test-Path $Reglages) {
        $lignes = [IO.File]::ReadAllLines($Reglages)
        $gardees = $lignes | Where-Object { $_ -notmatch $Marqueur }
        if ($gardees.Count -ne $lignes.Count) {
            [IO.File]::WriteAllLines($Reglages, [string[]]$gardees, (New-Object Text.UTF8Encoding $false))
        }
    }
}
function Nettoyer {
    if (Test-Path $FichierImport) { Remove-Item $FichierImport -Force }
    Retirer-Reglage-Temporaire
}

function Construire-Import($cleZai, $cleGemini) {
    $profils = [ordered]@{}
    if ($cleZai) {
        $profils['zai'] = [ordered]@{ apiProvider = 'zai'; zaiApiKey = $cleZai; zaiApiLine = 'international_api'; apiModelId = 'glm-4.7-flash'; rateLimitSeconds = 10 }
        $profils['zai-secours'] = [ordered]@{ apiProvider = 'zai'; zaiApiKey = $cleZai; zaiApiLine = 'international_api'; apiModelId = 'glm-4.5-flash'; rateLimitSeconds = 10 }
    }
    if ($cleGemini) {
        $profils['gemini'] = [ordered]@{ apiProvider = 'gemini'; geminiApiKey = $cleGemini; apiModelId = 'gemini-flash-lite-latest'; rateLimitSeconds = 5 }
    }
    [ordered]@{
        providerProfiles = [ordered]@{ currentApiConfigName = @($profils.Keys)[0]; apiConfigs = $profils }
        globalSettings   = [ordered]@{
            mode = 'orchestrateur'
            autoApprovalEnabled = $true; alwaysAllowReadOnly = $true; alwaysAllowWrite = $true
            alwaysAllowSubtasks = $true; alwaysAllowModeSwitch = $true; alwaysAllowExecute = $false
            codebaseIndexConfig = @{ codebaseIndexEnabled = $false }
        }
    }
}
function Ecrire-Import($cleZai, $cleGemini) {
    New-Item -ItemType Directory -Force (Split-Path $FichierImport) | Out-Null
    $json = Construire-Import $cleZai $cleGemini | ConvertTo-Json -Depth 6
    [IO.File]::WriteAllText($FichierImport, $json, (New-Object Text.UTF8Encoding $false))
}
function Ajouter-Reglage-Temporaire {
    $contenu = if (Test-Path $Reglages) { [IO.File]::ReadAllText($Reglages) } else { '{}' }
    if ($contenu -match '"(zoo-code|roo-cline)\.autoImportSettingsPath"' -and $contenu -notmatch $Marqueur) {
        throw 'Vos réglages VS Code contiennent déjà « autoImportSettingsPath » : retirez-le puis relancez.'
    }
    if ($contenu -match $Marqueur) { Retirer-Reglage-Temporaire; $contenu = [IO.File]::ReadAllText($Reglages) }
    $chemin = ($FichierImport | ConvertTo-Json)
    $ajout = "`n  `"zoo-code.autoImportSettingsPath`": $chemin, // $Marqueur`n  `"roo-cline.autoImportSettingsPath`": $chemin, // $Marqueur"
    $i = $contenu.IndexOf('{')
    if ($i -lt 0) { throw "Fichier de réglages VS Code illisible : $Reglages" }
    New-Item -ItemType Directory -Force (Split-Path $Reglages) | Out-Null
    [IO.File]::WriteAllText($Reglages, $contenu.Insert($i + 1, $ajout), (New-Object Text.UTF8Encoding $false))
}
if ($MyInvocation.InvocationName -eq '.') { return }  # chargé par les tests

Write-Host ''
Write-Host '=== Équipe d''agents IA : configuration automatique ===' -ForegroundColor Cyan
Info 'Rien n''est envoyé ailleurs que chez les fournisseurs de modèles que vous choisissez.'

try {
    # 1. VS Code et extension
    Etape 1 'VS Code et l''extension'
    $code = Trouver-Code
    if (-not $code) {
        Alerte 'VS Code est introuvable. J''ouvre la page de téléchargement : installez-le, puis relancez ce script.'
        Start-Process 'https://code.visualstudio.com/download'
        return
    }
    Ok 'VS Code trouvé.'
    $extensions = & $code --list-extensions 2>$null
    $aZoo = $extensions -contains 'ZooCodeOrganization.zoo-code'
    $aRoo = $extensions -contains 'RooVeterinaryInc.roo-cline'
    if (-not ($aZoo -or $aRoo)) {
        if (OuiNon 'L''extension Zoo Code n''est pas installée. L''installer depuis le Marketplace VS Code ?') {
            & $code --install-extension ZooCodeOrganization.zoo-code | Out-Null
            $aZoo = (& $code --list-extensions 2>$null) -contains 'ZooCodeOrganization.zoo-code'
        }
        if (-not $aZoo) { Alerte 'Extension absente : installez « Zoo Code » dans VS Code puis relancez.'; return }
    }
    Ok "Extension : $(@($(if ($aZoo) { 'Zoo Code' }), $(if ($aRoo) { 'Roo Code' })) -ne $null -join ' + ')"

    # 2. Dossier du projet
    Etape 2 'Dossier de votre projet'
    if (-not $Projet) {
        $Projet = Question 'Chemin du dossier du projet (créé s''il n''existe pas)' (Join-Path ([Environment]::GetFolderPath('Desktop')) 'mon-projet-ia')
    }
    $Projet = [IO.Path]::GetFullPath($Projet)
    $argsInstall = @{ Cible = $Projet }
    if (OuiNon 'Ajouter aussi les audits automatiques GitHub (sécurité, performance) ?' $false) { $argsInstall.AvecGithub = $true }
    & (Join-Path $PSScriptRoot 'installer.ps1') @argsInstall | Select-Object -Last 1 | ForEach-Object { Info $_ }
    Ok "Équipe installée dans $Projet"

    # 3. Clés API
    Etape 3 'Clés API (gratuites) : il en faut au moins une'
    Info 'Une clé est un mot de passe : ne la partagez jamais. Vous la créez vous-même sur le site.'
    $cleZai = Demander-Cle 'Z.ai (recommandé)' 'https://z.ai/manage-apikey/apikey-list' @(
        'Créez un compte ou connectez-vous, puis « API Keys » → « Create a new API key » → copiez.')  ${function:Tester-Zai}
    $cleGemini = Demander-Cle 'Google Gemini' 'https://aistudio.google.com/apikey' @(
        'Connectez-vous avec Google → « Create API key » → copiez (la clé commence par AIza).') ${function:Tester-Gemini}
    if (-not ($cleZai -or $cleGemini)) {
        Alerte 'Aucune clé : relancez le script quand vous en aurez une (ou ajoutez-la dans ⚙️ → Providers).'
        return
    }

    # 4. Fichier d'import pour l'extension
    Etape 4 'Préparation des réglages de l''extension'
    Ecrire-Import $cleZai $cleGemini
    $cleZai = $null; $cleGemini = $null
    Ajouter-Reglage-Temporaire
    Ok 'Réglages prêts : profils de modèles, mode Orchestrateur, auto-approbation (sauf commandes), indexation désactivée.'

    if ($SansLancer) { Info 'Option -SansLancer : arrêt avant l''ouverture de VS Code.'; return }

    # 5. Import par l'extension
    Etape 5 'Ouverture de VS Code et import des réglages'
    while (Get-Process -Name Code -ErrorAction SilentlyContinue) {
        Alerte 'VS Code est ouvert : fermez toutes ses fenêtres (l''import se fait au démarrage).'
        Read-Host '      Appuyez sur Entrée quand c''est fait' | Out-Null
    }
    Start-Process -FilePath $code -ArgumentList ('"' + $Projet + '"') -WindowStyle Hidden
    Info 'Dans VS Code :'
    Info ' - si on vous demande « Faites-vous confiance aux auteurs ? », répondez Oui ;'
    Info ' - cliquez sur l''icône Zoo Code (ou Roo Code) dans la barre de gauche ;'
    Info ' - attendez la notification « Settings imported » / « Paramètres importés ».'
    Read-Host '  ?   Appuyez sur Entrée quand la notification est apparue' | Out-Null
    Nettoyer
    Ok 'Fichier temporaire contenant les clés supprimé ; les clés sont dans le coffre sécurisé de VS Code.'

    # 6. Test
    Etape 6 'Test de l''équipe'
    $test = 'Test d''installation : présente l''équipe en 3 phrases, puis demande au Secrétaire général d''ajouter la ligne « Test d''installation réussi » dans journal/JOURNAL.md. Ne fais rien d''autre.'
    Set-Clipboard -Value $test
    Info 'Le message de test est copié. Dans le chat de l''extension :'
    Info ' 1. vérifiez en bas : mode « Orchestrateur (chef de projet) », profil « zai » ou « gemini » ;'
    Info ' 2. collez (Ctrl+V) puis Entrée.'
    Info 'Réussi si une ligne « Test d''installation réussi » apparaît dans journal/JOURNAL.md.'
    Info 'En cas d''erreur 429 (modèle surchargé) : choisissez le profil « zai-secours » puis « Continue ».'
    Write-Host ''
    Ok 'Configuration terminée. Guide complet : AGENTS-GUIDE.md'
}
catch {
    Alerte $_.Exception.Message
}
finally {
    if (-not $SansLancer) { Nettoyer }
}
