# Répare Roo Code 3.54 avec les versions récentes de VS Code.
# Roo cherche ripgrep dans <VS Code>\resources\app\node_modules\@vscode\ripgrep\bin\rg.exe,
# mais VS Code l'a déplacé dans ...\@vscode\ripgrep-universal\bin\win32-x64\rg.exe.
# Ce script copie le rg.exe d'origine de VS Code (signé par Microsoft) à l'endroit attendu.
# À lancer en administrateur (Program Files). À relancer après chaque mise à jour de VS Code.
$ErrorActionPreference = 'Stop'
$racine = 'C:\Program Files\Microsoft VS Code'
$fait = 0
Get-ChildItem $racine -Directory | ForEach-Object {
    $app = Join-Path $_.FullName 'resources\app\node_modules\@vscode'
    $source = Join-Path $app 'ripgrep-universal\bin\win32-x64\rg.exe'
    if (-not (Test-Path $source)) { return }
    $sig = Get-AuthenticodeSignature $source
    if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'O=Microsoft Corporation') {
        Write-Host "Signature non valide pour $source : arrêt, rien n'est copié." -ForegroundColor Red
        return
    }
    $dest = Join-Path $app 'ripgrep\bin'
    New-Item -ItemType Directory -Force $dest | Out-Null
    Copy-Item $source (Join-Path $dest 'rg.exe') -Force
    Write-Host "OK : rg.exe copié dans $dest" -ForegroundColor Green
    $fait++
}
if ($fait -eq 0) { Write-Host "Aucune version de VS Code à réparer trouvée." -ForegroundColor Yellow }
Write-Host "Redémarrez VS Code (fermez toutes ses fenêtres puis rouvrez-le)."
Read-Host "Appuyez sur Entrée pour fermer"
