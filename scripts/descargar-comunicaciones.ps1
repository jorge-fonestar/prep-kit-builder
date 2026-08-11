# Descarga las apps de comunicacion off-grid (Win/Linux/Android + firmware). Reanudable.
$ErrorActionPreference = 'Continue'
$curl = "$env:SystemRoot\System32\curl.exe"
$log  = "F:\10_COMUNICACIONES\descarga-comms.log"
function Log($m){ $ts=(Get-Date).ToString('yyyy-MM-dd HH:mm:ss'); $l="[$ts] $m"; Write-Output $l; Add-Content -Path $log -Value $l -Encoding utf8 }

$items = @(
  # --- Android ---
  @{ n='Meshtastic (Android)';   dest='F:\10_COMUNICACIONES\apps\Android\Meshtastic.apk';       url='https://github.com/meshtastic/Meshtastic-Android/releases/download/v2.8.0/androidApp-fdroid-universal-release.apk' }
  @{ n='Briar (Android)';        dest='F:\10_COMUNICACIONES\apps\Android\Briar.apk';            url='https://briarproject.org/apk/briar.apk' }
  @{ n='Sideband/Reticulum (Android)'; dest='F:\10_COMUNICACIONES\apps\Android\Sideband.apk';   url='https://github.com/markqvist/Sideband/releases/download/2.0.1/Sideband_2.0.1.apk' }
  @{ n='Syncthing (Android)';    dest='F:\10_COMUNICACIONES\apps\Android\Syncthing.apk';        url='https://github.com/syncthing/syncthing-android/releases/download/1.28.1/app-release.apk' }
  @{ n='Yggdrasil (Android)';    dest='F:\10_COMUNICACIONES\apps\Android\Yggdrasil.apk';        url='https://github.com/yggdrasil-network/yggdrasil-android/releases/download/v0.1-021/yggdrasil-android.apk' }
  # --- Windows ---
  @{ n='kiwix-tools (Windows)';  dest='F:\10_COMUNICACIONES\apps\Windows\kiwix-tools_win-x86_64.zip'; url='https://download.kiwix.org/release/kiwix-tools/kiwix-tools_win-x86_64-3.8.1.zip' }
  @{ n='Meshtastic Desktop (Win)'; dest='F:\10_COMUNICACIONES\apps\Windows\Meshtastic-Desktop.exe'; url='https://github.com/meshtastic/Meshtastic-Android/releases/download/v2.8.0/Meshtastic.Desktop-2.8.0.exe' }
  @{ n='Briar Desktop (Win)';    dest='F:\10_COMUNICACIONES\apps\Windows\Briar-Desktop.msi';     url='https://desktop.briarproject.org/msis/Briar-Desktop.msi' }
  @{ n='Sideband (Windows)';     dest='F:\10_COMUNICACIONES\apps\Windows\Sideband_Windows.zip';  url='https://github.com/markqvist/Sideband/releases/download/2.0.1/Sideband_2.0.1_Windows.zip' }
  @{ n='Syncthing (Windows)';    dest='F:\10_COMUNICACIONES\apps\Windows\syncthing-windows-amd64.zip'; url='https://github.com/syncthing/syncthing/releases/download/v2.1.3/syncthing-windows-amd64-v2.1.3.zip' }
  @{ n='Yggdrasil (Windows)';    dest='F:\10_COMUNICACIONES\apps\Windows\yggdrasil-x64.msi';     url='https://github.com/yggdrasil-network/yggdrasil-go/releases/download/v0.5.14/yggdrasil-0.5.14-x64.msi' }
  # --- Linux ---
  @{ n='kiwix-tools (Linux)';    dest='F:\10_COMUNICACIONES\apps\Linux\kiwix-tools_linux-x86_64.tar.gz'; url='https://download.kiwix.org/release/kiwix-tools/kiwix-tools_linux-x86_64-3.8.2.tar.gz' }
  @{ n='Syncthing (Linux)';      dest='F:\10_COMUNICACIONES\apps\Linux\syncthing-linux-amd64.tar.gz'; url='https://github.com/syncthing/syncthing/releases/download/v2.1.3/syncthing-linux-amd64-v2.1.3.tar.gz' }
  @{ n='Yggdrasil (Linux .deb)'; dest='F:\10_COMUNICACIONES\apps\Linux\yggdrasil-amd64.deb';     url='https://github.com/yggdrasil-network/yggdrasil-go/releases/download/v0.5.14/yggdrasil-0.5.14-amd64.deb' }
  @{ n='Sideband (Linux AppImage)'; dest='F:\10_COMUNICACIONES\apps\Linux\Sideband_x86_64.AppImage'; url='https://github.com/markqvist/Sideband/releases/download/2.0.1/Sideband_2.0.1_x86_64.appimage' }
  @{ n='Briar Desktop (Linux AppImage)'; dest='F:\10_COMUNICACIONES\apps\Linux\briar-desktop-x64.AppImage'; url='https://desktop.briarproject.org/appimage/briar-desktop-x64.AppImage' }
  # --- Firmware para los nodos LoRa de Meshtastic ---
  @{ n='Meshtastic firmware ESP32'; dest='F:\10_COMUNICACIONES\apps\firmware-meshtastic\firmware-esp32.zip'; url='https://github.com/meshtastic/firmware/releases/download/v2.7.26.54e0d8d/firmware-esp32-2.7.26.54e0d8d.zip' }
)

Log "=== INICIO descarga apps COMUNICACIONES ($($items.Count)) ==="
foreach ($it in $items) {
  if (Test-Path "$($it.dest).done") { Log "YA: $($it.n)"; continue }
  Log "Descargando: $($it.n)"
  & $curl -L -C - --retry 6 --retry-delay 15 --retry-connrefused --create-dirs -o $it.dest $it.url
  if ($LASTEXITCODE -eq 0 -and (Test-Path $it.dest) -and (Get-Item $it.dest).Length -gt 500000) {
    New-Item -ItemType File -Path "$($it.dest).done" -Force | Out-Null
    Log ("OK ({0:N0} MB): {1}" -f ((Get-Item $it.dest).Length/1MB), $it.n)
  } else { Log "FALLO (curl=$LASTEXITCODE): $($it.n)" }
}
Log "=== FIN comunicaciones ==="
