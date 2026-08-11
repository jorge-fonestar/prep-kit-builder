# =====================================================================
#  descargar-apps.ps1  -  Descarga las apps/APKs esenciales a F:\01_APPS
#  Reanudable (curl -C -). Relanzar si se corta.
# =====================================================================
$ErrorActionPreference = 'Continue'
$curl = "$env:SystemRoot\System32\curl.exe"
$H    = @{ 'User-Agent' = 'kit-offline' }
$log  = "F:\_descargas\logs\descarga-apps.log"
function Log($m){ $ts=(Get-Date).ToString('yyyy-MM-dd HH:mm:ss'); $l="[$ts] $m"; Write-Output $l; Add-Content -Path $log -Value $l -Encoding utf8 }

# KeePassXC: su release 'latest' no esta marcada -> resolver el Win64.msi mas reciente
$keepass = $null
try {
  $rels = Invoke-RestMethod "https://api.github.com/repos/keepassxc/keepassxc/releases?per_page=10" -Headers $H -ErrorAction Stop
  foreach ($r in $rels) { $a = $r.assets | Where-Object { $_.name -match 'Win64\.msi$' } | Select-Object -First 1; if ($a) { $keepass = $a.browser_download_url; break } }
} catch {}

$items = @(
  @{ n='Kiwix Android (universal)'; dest='F:\01_APPS\Android\kiwix-universal.apk'; url='https://github.com/kiwix/kiwix-android/releases/download/v3.14.1/v3.14.1-universal-standalone.apk' }
  @{ n='Kiwix Android (arm64)';     dest='F:\01_APPS\Android\kiwix-arm64.apk';     url='https://github.com/kiwix/kiwix-android/releases/download/v3.14.1/v3.14.1-arm64-v8a-standalone.apk' }
  @{ n='Organic Maps (APK)';        dest='F:\01_APPS\Android\OrganicMaps.apk';     url='https://github.com/organicmaps/organicmaps/releases/download/2026.07.23-6-android/OrganicMaps-26072306-web-release.apk' }
  @{ n='PocketPal IA (APK)';        dest='F:\01_APPS\Android\PocketPal.apk';       url='https://github.com/a-ghorbani/pocketpal-ai/releases/download/v1.16.1/app-prod-release.apk' }
  @{ n='KoboldCpp (PC, IA)';        dest='F:\01_APPS\Windows\koboldcpp.exe';       url='https://github.com/LostRuins/koboldcpp/releases/download/v1.118.1/koboldcpp.exe' }
  @{ n='VeraCrypt (PC, cifrado)';   dest='F:\01_APPS\Windows\VeraCrypt-Setup.exe'; url='https://github.com/veracrypt/VeraCrypt/releases/download/VeraCrypt_1.26.29/VeraCrypt.Setup.1.26.29.exe' }
)
if ($keepass) { $items += @{ n='KeePassXC (PC, contrasenas)'; dest='F:\01_APPS\Windows\KeePassXC-Win64.msi'; url=$keepass } }

Log "=== INICIO descarga APPS ($($items.Count) ficheros) ==="
foreach ($it in $items) {
  if (Test-Path "$($it.dest).done") { Log "YA COMPLETO: $($it.n)"; continue }
  Log "Descargando: $($it.n)"
  & $curl -L -C - --retry 6 --retry-delay 15 --retry-connrefused --create-dirs -o $it.dest $it.url
  if ($LASTEXITCODE -eq 0 -and (Test-Path $it.dest) -and (Get-Item $it.dest).Length -gt 100000) {
    New-Item -ItemType File -Path "$($it.dest).done" -Force | Out-Null
    Log ("OK ({0:N0} MB): {1}" -f ((Get-Item $it.dest).Length/1MB), $it.n)
  } else { Log "FALLO (curl=$LASTEXITCODE): $($it.n) -- se reintenta al relanzar" }
}
Log "=== FIN apps ==="
