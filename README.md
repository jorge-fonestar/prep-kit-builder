# 🧰 Kit de Supervivencia Digital Offline — Constructor

Scripts y guías para construir un **disco de conocimiento y herramientas que funciona SIN internet**: enciclopedias, mapas con puntos de agua y refugios, IA local, primeros auxilios, supervivencia, radio, biblioteca y un punto de comunicación vecinal.

> **Este repositorio NO contiene el contenido descargado** (unos 66 GB). Contiene el **"cómo"**: los scripts que descargan cada cosa de su **fuente original** (Kiwix, OpenStreetMap, etc.) y las guías de uso. Así el repo es pequeño, legal y sin datos personales. Tú ejecutas los scripts y montas tu propio kit.

---

## ⚠️ Qué NO incluye este repo (a propósito)

- **El contenido** (ZIM de Wikipedia, mapas `.mwm`, modelos de IA, PDFs, apps): es enorme y cada cosa tiene su licencia. Los scripts lo bajan de origen.
- **Datos personales** ni **material con derechos de autor** (libros, etc.).

## 🗂️ Estructura del kit que construyen los scripts

| Carpeta | Contenido |
|---|---|
| `01_APPS` | Apps (Android APK + Windows portables): Kiwix, Organic Maps, PocketPal, KoboldCpp, AnythingLLM, GPXSee, lectores… |
| `02_WIKIS` | Enciclopedias offline en formato ZIM (se leen con Kiwix) |
| `03_MAPAS` | Mapas de Organic Maps (`.mwm`) + mapa vectorial Mapsforge + tema Elevate |
| `04_IA` | Modelos de IA locales (GGUF) + carpeta `RAG` (pregúntale a tus documentos) |
| `05_SALUD` | Primeros auxilios, "Donde no hay doctor", RCP (PDF) |
| `06_SUPERVIVENCIA` | Agua, alimentos, plantas comestibles, solar, manuales |
| `07_RADIO` | Frecuencias, band plans, manuales, chuletas |
| `08_DOCS_PERSONALES` | *(tuyo)* documentos privados en contenedor cifrado |
| `09_BIBLIOTECA` | *(tuyo)* libros y entretenimiento |
| `10_COMUNICACIONES` | Apps de red local/mesh (Briar, Syncthing) + portal web + manual técnico |

## 🛠️ Cómo construir el kit

1. **Consigue un disco** (SSD o tarjeta grande) y **formatéalo en exFAT** (compatible con Windows, Android, Linux y Mac; admite ficheros grandes).
2. **Crea la estructura** de carpetas de arriba (`01_APPS`, `02_WIKIS`, …).
3. **Adapta la letra de disco:** los scripts usan `F:` como raíz del kit — cambia `F:` por la letra de **tu** disco (busca y reemplaza en cada `.ps1`).
4. **Ejecuta los scripts** (`scripts/`) en PowerShell (Windows). Usan `curl.exe` (incluido en Windows 10/11) y son **reanudables**:
   - `descargar-enciclopedias-y-ia.ps1` — ZIM de enciclopedias + modelos de IA (lo más grande).
   - `descargar-docs-salud-radio.ps1` — PDFs de salud, supervivencia y radio.
   - `descargar-apps.ps1` — apps (APKs Android + portables de Windows).
   - `descargar-organicmaps.ps1` — mapas `.mwm` de Organic Maps (usa `listas/organicmaps-regiones.txt`).
   - `descargar-comunicaciones.ps1` — apps de comunicación local (Briar, Syncthing).
   - `copiar-a-microsd.ps1` — copia un "kit mínimo" a una segunda tarjeta portátil.
5. **Fase manual** (ver `guias/`): montar el RAG con AnythingLLM, cargar los `.mwm` en Organic Maps, etc.

## 📖 Guías (`guias/`)

- `00_LEEME.html` — índice maestro del kit.
- `LEEME-RAG.html` — montar "pregúntale a tus documentos" (AnythingLLM + un modelo local), con solución de problemas.
- `LEEME-mapas.html` — instalar los mapas en Organic Maps (móvil) y QMapShack/GPXSee (PC).
- `chuletas-radio.html` — frecuencias de emergencia, código, band plan.
- `NOTAS-descargas-manuales.md` — checklist de la fase manual.

## 📡 Punto de comunicación vecinal (`web/`)

- `index.html` — portal para servir a los vecinos (apps, guías, mapas, enciclopedias, guía de walkies PMR con el protocolo 3-3-3).
- `manual-tecnico.html` — cómo montar el punto (servidor de ficheros + WiFi + mensajería Briar).

## 🙏 Fuentes del contenido (respeta sus licencias)

- **Kiwix** y los ZIM (Wikipedia CC-BY-SA, MedlinePlus, iFixit, etc.) — kiwix.org
- **OpenStreetMap** / **Organic Maps** / **OpenAndroMaps** — mapas
- **Hesperian** ("Donde no hay doctor"), **IFRC** (primeros auxilios), **FAO**, **IDAE**
- **Qwen** (modelos de IA), **AnythingLLM**, **Briar**, **Syncthing**, **Kiwix**, **Organic Maps**, **GPXSee**

## 📜 Licencia

Los **scripts y guías de este repositorio** se publican bajo licencia MIT (haz lo que quieras, sin garantía). El **contenido que descargan** tiene **sus propias licencias**: respétalas y no lo redistribuyas si no está permitido.

## ⚠️ Avisos

- Las **versiones y URLs** de descarga cambian con el tiempo; revísalas si algún script falla.
- **Adapta** las regiones de mapas y el idioma a tu zona.
- Información de **referencia**: verifica siempre lo crítico (dosis médicas, frecuencias, normativa) con la fuente oficial.
