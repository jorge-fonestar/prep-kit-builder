# Descarga los mapas .mwm de Organic Maps (Espana + Portugal + Francia) version 260624.
# Van en OrganicMaps-mwm\260624\. Reanudable (curl -C -). Relanzar si se corta.
$ErrorActionPreference = 'Continue'
$curl = "$env:SystemRoot\System32\curl.exe"
$ver  = "260624"
$base = "https://cdn.organicmaps.app/maps/$ver/"
$out  = "F:\03_MAPAS\OrganicMaps-mwm\$ver"
$log  = "F:\03_MAPAS\OrganicMaps-mwm\descarga.log"
New-Item -ItemType Directory -Path $out -Force | Out-Null
function Log($m){ $ts=(Get-Date).ToString('yyyy-MM-dd HH:mm:ss'); $l="[$ts] $m"; Write-Output $l; Add-Content -Path $log -Value $l -Encoding utf8 }

# Base del mundo + todas las regiones del fichero
$names = @('World','WorldCoasts') + (Get-Content "F:\03_MAPAS\OrganicMaps-mwm\_regiones.txt")
Log "=== INICIO Organic Maps mwm ($($names.Count) ficheros) ==="
$i = 0
foreach ($n in $names) {
  $i++
  $n = $n.Trim(); if (-not $n) { continue }
  $dest = Join-Path $out ($n + '.mwm')
  if (Test-Path "$dest.done") { continue }
  $url = $base + [uri]::EscapeDataString($n) + '.mwm'
  & $curl -L -C - --retry 6 --retry-delay 10 --retry-connrefused -o $dest $url
  if ($LASTEXITCODE -eq 0 -and (Test-Path $dest) -and (Get-Item $dest).Length -gt 50000) {
    New-Item -ItemType File -Path "$dest.done" -Force | Out-Null
    Log ("[$i/$($names.Count)] OK ({0:N1} MB): {1}" -f ((Get-Item $dest).Length/1MB), $n)
  } else { Log "[$i/$($names.Count)] FALLO (curl=$LASTEXITCODE): $n" }
}
$tot = (Get-ChildItem $out -File -Filter *.mwm | Measure-Object Length -Sum).Sum
Log ("=== FIN. {0} mwm, {1:N2} GB ===" -f (Get-ChildItem $out -Filter *.mwm).Count, ($tot/1GB))
