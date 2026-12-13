# Hacedor de Cajitas Láser (v3.6.0) — Web/PWA + Mac (.dmg)

App web/PWA y aplicación nativa para Mac para diseñar cajitas paramétricas de MDF 3 mm con ensambles, tapas y dobleces flexibles (*living hinge*), visor 3D WebGL, texto, 50 figuras, vectorizador automático y exportación SVG 1:1 para LightBurn (40×40 cm).

Funciona **100 % sin dependencias externas** (todo el CSS, 3D WebGL, vectorizador, 50 figuras y exportador LightBurn SVG vienen incluidos dentro).

## Abrir la App Web (GitHub Pages)

- **Enlace público:** https://jhnbss.github.io/hacedor-cajitas-laser/

Puedes instalarla como App (funciona **sin internet** después de abrirla la primera vez):
- **En Mac (Safari):** *Archivo → Agregar al Dock*.
- **En Mac / Windows (Chrome / Edge):** clic en el ícono **Instalar** en la barra de direcciones.
- **En iPhone / iPad:** botón *Compartir → Agregar a inicio*.

---

## Compilar la App nativa de Mac (`.dmg` / `.app`)

Usa la carpeta **`mac-app/`**:

### Requisitos en tu Mac (solo 1 vez)
- Tener instalado **Node.js (LTS)** desde https://nodejs.org

### Pasos (2 formas)
- **Forma fácil:** haz doble clic en **`COMPILAR_EN_MAC.command`** dentro de `mac-app/`.
  *(Si macOS pide permiso la primera vez: clic derecho → Abrir).*
- **O desde la Terminal de Mac:**
  ```bash
  cd mac-app
  npm install
  npm run build:mac
  ```
  *(Si solo quieres compilar para tu Mac Apple Silicon M1/M2/M3/M4 más rápido: `npm run build:mac:arm64`, o universal Intel + Apple Silicon: `npm run build:mac:universal`.)*

Al terminar, se abrirá la carpeta **`mac-app/dist/`** con tu instalador **`Hacedor de Cajitas Láser-3.6.0.dmg`** listo para arrastrar a **Aplicaciones** y compartir con otros usuarios de Mac.

> **Nota de macOS Gatekeeper al compartir un `.dmg` sin cuenta Apple Developer:**
> Si envías el `.dmg` a otro Mac, la primera vez que lo abran deben hacer **clic derecho → Abrir** (o ir a *Configuración del Sistema → Privacidad y Seguridad → Abrir igualmente*).
