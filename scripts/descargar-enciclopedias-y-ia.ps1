# =====================================================================
#  descargar.ps1  -  Descarga automatica del Kit OFFLINE al disco F:
# ---------------------------------------------------------------------
#  - Usa curl.exe (viene incluido en Windows 10/11).
#  - REANUDABLE: si se corta la conexion o apagas el PC, vuelve a
#    ejecutar este mismo script y continua por donde iba.
#  - Marca cada fichero terminado con un ".done" para no repetirlo.
#
#  Como ejecutarlo:
#     Boton derecho > "Ejecutar con PowerShell"
#     o en una consola:  powershell -ExecutionPolicy Bypass -File F:\_descargas\descargar.ps1
# =====================================================================

$ErrorActionPreference = 'Continue'
$curl = "$env:SystemRoot\System32\curl.exe"
$log  = "F:\_descargas\logs\descarga.log"

function Log($m) {
  $ts = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss')
  $line = "[$ts] $m"
  Write-Output $line
  Add-Content -Path $log -Value $line -Encoding utf8
}

# Lista de descargas (orden: de mas pequeno a mas grande).
# bytes = tamano exacto conocido (0 = desconocido, se valida por exito de curl).
$items = @(
  @{ n="Ham Radio StackExchange (EN)";  dest="F:\02_WIKIS\ham.stackexchange.com_en_all_2026-02.zim";          bytes=75614208;    url="https://download.kiwix.org/zim/stack_exchange/ham.stackexchange.com_en_all_2026-02.zim" }
  @{ n="Wikilibros ES (manuales)";      dest="F:\02_WIKIS\wikibooks_es_all_maxi_2025-10.zim";                 bytes=0;           url="https://download.kiwix.org/zim/wikibooks/wikibooks_es_all_maxi_2025-10.zim" }
  @{ n="Appropedia (EN, off-grid)";     dest="F:\02_WIKIS\appropedia_en_all_maxi_2026-02.zim";                bytes=581642240;   url="https://download.kiwix.org/zim/other/appropedia_en_all_maxi_2026-02.zim" }
  @{ n="Wikipedia Medica ES";           dest="F:\02_WIKIS\wikipedia_es_medicine_maxi_2026-07.zim";            bytes=656736256;   url="https://download.kiwix.org/zim/wikipedia/wikipedia_es_medicine_maxi_2026-07.zim" }
  @{ n="MedlinePlus ES (salud NIH)";    dest="F:\02_WIKIS\medlineplus.gov_es_all_2024-12.zim";                bytes=0;           url="https://download.kiwix.org/zim/zimit/medlineplus.gov_es_all_2024-12.zim" }
  @{ n="Modelo IA pequeno (movil) Qwen2.5-3B"; dest="F:\04_IA\Qwen2.5-3B-Instruct-Q4_K_M.gguf";               bytes=0;           url="https://huggingface.co/bartowski/Qwen2.5-3B-Instruct-GGUF/resolve/main/Qwen2.5-3B-Instruct-Q4_K_M.gguf" }
  @{ n="EcuRed (enciclopedia ES)";      dest="F:\02_WIKIS\ecured_es_all_2019-05.zim";                         bytes=0;           url="https://download.kiwix.org/zim/other/ecured_es_all_2019-05.zim" }
  @{ n="iFixit (EN, reparaciones)";     dest="F:\02_WIKIS\ifixit_en_all_2025-12.zim";                         bytes=3570696192;  url="https://download.kiwix.org/zim/ifixit/ifixit_en_all_2025-12.zim" }
  @{ n="Electronics StackExchange (EN)"; dest="F:\02_WIKIS\electronics.stackexchange.com_en_all_2026-02.zim"; bytes=4182460416;  url="https://download.kiwix.org/zim/stack_exchange/electronics.stackexchange.com_en_all_2026-02.zim" }
  @{ n="Modelo IA mediano (portatil) Qwen2.5-7B"; dest="F:\04_IA\Qwen2.5-7B-Instruct-Q4_K_M.gguf";            bytes=0;           url="https://huggingface.co/bartowski/Qwen2.5-7B-Instruct-GGUF/resolve/main/Qwen2.5-7B-Instruct-Q4_K_M.gguf" }
  @{ n="Wikipedia ES COMPLETA con imagenes"; dest="F:\02_WIKIS\wikipedia_es_all_maxi_2026-05.zim";            bytes=40766243840; url="https://download.kiwix.org/zim/wikipedia/wikipedia_es_all_maxi_2026-05.zim" }
)

Log "==================================================================="
Log "INICIO descarga Kit OFFLINE  ($($items.Count) ficheros)"
Log "==================================================================="

$i = 0
foreach ($it in $items) {
  $i++
  $dest = $it.dest; $url = $it.url; $name = Split-Path $dest -Leaf
  $tag  = "[$i/$($items.Count)] $($it.n)"

  if (Test-Path "$dest.done") { Log "$tag -> YA COMPLETO (omitido)"; continue }

  # Pre-check: si ya existe con el tamano exacto esperado, marcar completo.
  if ($it.bytes -gt 0 -and (Test-Path $dest) -and (Get-Item $dest).Length -eq $it.bytes) {
    New-Item -ItemType File -Path "$dest.done" -Force | Out-Null
    Log "$tag -> YA COMPLETO (tamano correcto)"; continue
  }

  Log "$tag -> Descargando: $name"
  & $curl -L -C - --retry 6 --retry-delay 15 --retry-connrefused --create-dirs -o $dest $url
  $code = $LASTEXITCODE
  $len  = 0; if (Test-Path $dest) { $len = (Get-Item $dest).Length }

  if ($code -eq 0 -and ($it.bytes -eq 0 -or $len -ge [math]::Floor($it.bytes * 0.999))) {
    New-Item -ItemType File -Path "$dest.done" -Force | Out-Null
    Log "$tag -> OK ($([math]::Round($len/1GB,2)) GB)"
  }
  elseif ($it.bytes -gt 0 -and $len -ge [math]::Floor($it.bytes * 0.999)) {
    New-Item -ItemType File -Path "$dest.done" -Force | Out-Null
    Log "$tag -> OK ($([math]::Round($len/1GB,2)) GB) [curl=$code, tamano correcto]"
  }
  elseif ($code -eq 33 -or $code -eq 36 -or $code -eq 416) {
    New-Item -ItemType File -Path "$dest.done" -Force | Out-Null
    Log "$tag -> OK (ya estaba completo) [curl=$code]"
  }
  else {
    Log "$tag -> INCOMPLETO/FALLO (curl=$code, $([math]::Round($len/1MB,0)) MB bajados). Se reanudara al relanzar el script."
  }
}

Log "==================================================================="
Log "FIN. Si hay algun INCOMPLETO/FALLO, vuelve a ejecutar el script."
Log "==================================================================="
