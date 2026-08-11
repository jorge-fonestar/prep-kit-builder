# =====================================================================
#  copiar-a-microsd.ps1  -  Copia un "kit minimo vital" de F: a otra unidad
# ---------------------------------------------------------------------
#  Uso:
#     powershell -ExecutionPolicy Bypass -File F:\_descargas\copiar-a-microsd.ps1 -Destino G:
#  (cambia G: por la letra de tu microSD)
#
#  - Copia solo una seleccion esencial (~50 GB) que cabe en 128 GB.
#  - Usa robocopy (reanudable con /Z). Puedes relanzarlo si se corta.
#  - Edita la lista $incluir para llevarte mas o menos cosas.
# =====================================================================
param(
  [Parameter(Mandatory=$true)][string]$Destino
)

$origen = "F:"
$Destino = $Destino.TrimEnd('\',':') + ":"   # normaliza a "G:"

if (-not (Test-Path "$Destino\")) { Write-Host "ERROR: la unidad $Destino no existe o no esta conectada." -ForegroundColor Red; return }

# --- Seleccion "kit minimo vital" (rutas relativas dentro de F:) ---
$incluir = @(
  "00_LEEME.html",
  "01_APPS",
  "03_MAPAS",
  "05_SALUD",
  "06_SUPERVIVENCIA",
  "07_RADIO",
  "09_BIBLIOTECA",
  "10_COMUNICACIONES",
  "_descargas\NOTAS-descargas-manuales.md",
  "04_IA\Qwen2.5-3B-Instruct-Q4_K_M.gguf",
  "04_IA\RAG",
  "02_WIKIS\wikipedia_es_all_maxi_2026-05.zim",
  "02_WIKIS\gutenberg_es_all_2026-01.zim",
  "02_WIKIS\medlineplus.gov_es_all_2024-12.zim",
  "02_WIKIS\wikipedia_es_medicine_maxi_2026-07.zim",
  "02_WIKIS\ifixit_en_all_2025-12.zim",
  "02_WIKIS\appropedia_en_all_maxi_2026-02.zim",
  "02_WIKIS\ham.stackexchange.com_en_all_2026-02.zim"
)

# --- Calcular tamano total y espacio libre ---
$total = 0
foreach ($rel in $incluir) {
  $p = Join-Path $origen $rel
  if (Test-Path $p) {
    if ((Get-Item $p).PSIsContainer) { $total += (Get-ChildItem $p -Recurse -File | Measure-Object Length -Sum).Sum }
    else { $total += (Get-Item $p).Length }
  } else { Write-Host "  (aviso) no existe aun: $rel" -ForegroundColor Yellow }
}
$libre = (Get-Volume -DriveLetter $Destino.TrimEnd(':')).SizeRemaining
Write-Host ("A copiar: {0:N1} GB   |   Libre en {1} {2:N1} GB" -f ($total/1GB), $Destino, ($libre/1GB)) -ForegroundColor Cyan
if ($total -gt $libre) { Write-Host "ERROR: no cabe. Edita la lista `$incluir para quitar cosas." -ForegroundColor Red; return }

# --- Copiar con robocopy (reanudable) ---
foreach ($rel in $incluir) {
  $src = Join-Path $origen $rel
  if (-not (Test-Path $src)) { continue }
  $dst = Join-Path $Destino $rel
  if ((Get-Item $src).PSIsContainer) {
    Write-Host ">> Carpeta: $rel" -ForegroundColor Green
    robocopy $src $dst /MIR /Z /J /R:3 /W:5 /NFL /NDL /NP | Out-Null
  } else {
    $srcDir = Split-Path $src -Parent; $dstDir = Split-Path $dst -Parent; $file = Split-Path $src -Leaf
    if (-not (Test-Path $dstDir)) { New-Item -ItemType Directory -Path $dstDir -Force | Out-Null }
    Write-Host ">> Fichero: $rel" -ForegroundColor Green
    robocopy $srcDir $dstDir $file /Z /J /R:3 /W:5 /NFL /NDL /NP | Out-Null
  }
}
Write-Host "LISTO. Kit minimo copiado a $Destino" -ForegroundColor Cyan
