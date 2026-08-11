# =====================================================================
#  descargar-docs.ps1  -  Descarga los PDFs de la Fase 2 (salud/superv/radio)
#  Reanudable. Valida que cada fichero sea realmente un PDF (magic %PDF).
# =====================================================================
$ErrorActionPreference = 'Continue'
$curl = "$env:SystemRoot\System32\curl.exe"
$log  = "F:\_descargas\logs\descarga-docs.log"
function Log($m){ $ts=(Get-Date).ToString('yyyy-MM-dd HH:mm:ss'); $l="[$ts] $m"; Write-Output $l; Add-Content -Path $log -Value $l -Encoding utf8 }

$items = @(
  # --- 05_SALUD ---
  @{ n='Donde no hay doctor';        dest='F:\05_SALUD\Donde_no_hay_doctor.pdf';                 url='https://biblioteca.mujica.org/hesperian/donde_no_hay_doctor.pdf' }
  @{ n='Donde no hay dentista';      dest='F:\05_SALUD\Donde_no_hay_dentista.pdf';               url='https://biblioteca.mujica.org/hesperian/donde_no_hay_dentista.pdf' }
  @{ n='Primeros auxilios IFRC 2020';dest='F:\05_SALUD\Primeros_auxilios_IFRC_2020.pdf';         url='https://www.globalfirstaidcentre.org/wp-content/uploads/2021/02/DIRECTRICES-PPAA2020-2.pdf' }
  @{ n='RCP basica (ilustrada)';     dest='F:\05_SALUD\RCP_basica.pdf';                          url='https://www.euskadi.eus/contenidos/informacion/emer_consejos_parada/es_emer/adjuntos/Manual_RCP_castellano.pdf' }
  # --- 06_SUPERVIVENCIA ---
  @{ n='Potabilizacion agua (SODIS)';dest='F:\06_SUPERVIVENCIA\Agua_SODIS_desinfeccion_solar.pdf';url='https://bdd.pseau.org/outils/ouvrages/eawag_sodis_desinfeccion_solar_del_agua_2005.pdf' }
  @{ n='Conservacion alimentos (FAO)';dest='F:\06_SUPERVIVENCIA\Conservacion_alimentos_FAO.pdf'; url='https://www.fao.org/3/y5771s/y5771s.pdf' }
  @{ n='Plantas silvestres comestibles';dest='F:\06_SUPERVIVENCIA\Plantas_silvestres_comestibles.pdf';url='https://ciudad-huerto.org/wp-content/uploads/2016/03/Plantas-silvestres-comestibles.pdf' }
  @{ n='Solar FV aislada (IDAE)';    dest='F:\06_SUPERVIVENCIA\Solar_FV_aislada_IDAE.pdf';        url='https://www.idae.es/uploads/documentos/documentos_pliego_condiciones_tecnicas_instalaciones_aisladas_red_843370f2.pdf' }
  # --- 07_RADIO ---
  @{ n='CNAF (frecuencias Espana)';  dest='F:\07_RADIO\CNAF.pdf';                                url='https://www.ure.es/download/?wpdmdl=753767' }
  @{ n='IARU R1 Band Plan HF';       dest='F:\07_RADIO\IARU_R1_BandPlan_HF.pdf';                 url='https://www.iaru-r1.org/wp-content/uploads/2019/08/hf_r1_bandplan.pdf' }
  @{ n='IARU R1 Band Plan UHF';      dest='F:\07_RADIO\IARU_R1_BandPlan_UHF.pdf';                url='https://www.iaru-r1.org/wp-content/uploads/2021/03/UHF-Bandplan.pdf' }
  @{ n='Manual Baofeng UV-82 (ES)';  dest='F:\07_RADIO\Manual_Baofeng_UV-82_ES.pdf';             url='https://jumpseller.s3.eu-west-1.amazonaws.com/store/electro-sat/assets/UV-82_Spanish.pdf' }
)

Log "=== INICIO descarga DOCS Fase 2 ($($items.Count)) ==="
foreach ($it in $items) {
  if (Test-Path "$($it.dest).done") { Log "YA COMPLETO: $($it.n)"; continue }
  Log "Descargando: $($it.n)"
  & $curl -L -C - --retry 5 --retry-delay 10 --retry-connrefused --create-dirs -o $it.dest $it.url
  $ok = $false
  if ((Test-Path $it.dest) -and (Get-Item $it.dest).Length -gt 20KB) {
    try { $fs=[IO.File]::OpenRead($it.dest); $b=New-Object byte[] 5; [void]$fs.Read($b,0,5); $fs.Close();
          if ([Text.Encoding]::ASCII.GetString($b) -like '%PDF*') { $ok=$true } } catch {}
  }
  if ($ok) { New-Item -ItemType File -Path "$($it.dest).done" -Force | Out-Null; Log ("OK ({0:N1} MB): {1}" -f ((Get-Item $it.dest).Length/1MB), $it.n) }
  else { Log "FALLO o no es PDF: $($it.n) (revisar URL)"; }
}
Log "=== FIN docs ==="
