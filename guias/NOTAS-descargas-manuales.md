# Estado del Kit OFFLINE y pendientes

Actualizado: 2026-08-06

## ✅ COMPLETADO (descargado y verificado)

**02_WIKIS — 9 enciclopedias** (se leen con Kiwix):
Wikipedia ES completa · MedlinePlus · Wikipedia Médica · EcuRed · Wikilibros · iFixit (EN) · Appropedia (EN) · Electronics StackExchange (EN) · Ham Radio StackExchange (EN).

**04_IA — 2 modelos** GGUF: Qwen2.5-3B (móvil) y Qwen2.5-7B (PC).

**01_APPS — apps** (Android APK + Windows, casi todo PORTABLE):
- Android: Kiwix, Organic Maps, PocketPal, Vespucci (mapa offline desde el disco).
- Windows portables: Kiwix Desktop, KoboldCpp, KeePassXC, SumatraPDF, 7-Zip, VLC, QMapShack.
- Windows con instalador: VeraCrypt (portable con su botón "Extract").

**03_MAPAS — mapa vectorial España-Portugal** (Mapsforge, con relieve). Se abre en QMapShack (PC) y en apps Android tipo OruxMaps/Cruiser.

**05_SALUD**: Donde no hay doctor · Donde no hay dentista · Primeros auxilios IFRC 2020 · RCP básica.

**06_SUPERVIVENCIA**: Agua SODIS · Conservación de alimentos (FAO) · Plantas silvestres comestibles · Solar FV aislada (IDAE).

**07_RADIO**: CNAF (frecuencias España) · IARU Band Plan HF y UHF · Manual Baofeng UV-82 · chuletas (00_chuletas-radio.html).

---

## ⏳ PENDIENTE (manual o tu decisión)

- **03_MAPAS — móvil SIN conexión**: con **Vespucci** (en `01_APPS\Android`) → Preferencias → capa de fondo → Mapsforge → el `.map` de `03_MAPAS`. 100% offline desde el disco. Alternativa con cobertura: Organic Maps descargando la región (mejor interfaz). *(OruxMaps/Cruiser ya solo están en Google Play.)*
- [ ] **07_RADIO — repetidores España**: no hay PDF oficial único; referencia web URE (ure.es/repetidores). Se puede guardar la página si interesa.
- [ ] **08_DOCS_PERSONALES**: crear tu contenedor cifrado (VeraCrypt o base KeePassXC) con DNI, seguros, contactos, contraseñas. **Nunca sin cifrar.**
- [ ] **09_BIBLIOTECA**: libros. Opción limpia = ZIM de Project Gutenberg en español (se lee con Kiwix). También tus ebooks (Calibre).
- [ ] *(Opcional)* IGN topográficos de tu zona (centrodedescargas.cnig.es).

## Recordatorios de uso
- **Enciclopedias**: Kiwix → añadir carpeta `02_WIKIS`.
- **Mapa en PC**: abre `01_APPS\Windows\QMapShack-portable\qmapshack.exe` → añade el `.map` de `03_MAPAS`.
- **IA móvil**: PocketPal → Load model → `.gguf` de `04_IA`. **IA PC**: `koboldcpp.exe` → el `.gguf`.
- **PDFs**: `SumatraPDF-portable\SumatraPDF.exe`.
- **Reanudar descargas**: relanzar `descargar.ps1` / `descargar-docs.ps1` (continúan solos).
