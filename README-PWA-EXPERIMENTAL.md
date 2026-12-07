# Un Caracol — PWA experimental

Esta copia se construyó desde la rama `main` del repositorio original.
No sustituye ni modifica la publicación oficial.

## Qué cambia

Solo se agregan capacidades de aplicación instalable:
- manifiesto PWA e iconos;
- registro de Service Worker;
- caché offline limitada a los recursos de Un Caracol;
- copia local de la mascota para que también esté disponible sin Internet.

El HTML de juego, los niveles, las guías, el lienzo, el desplazamiento, el zoom, los controles, los mensajes, los sonidos y la evaluación se conservan desde la versión original. La referencia externa de la mascota se cambia a una copia local únicamente en este paquete experimental.

## Probar en macOS con Chrome

1. Descarga el ZIP de la rama `pwa-experimental` desde GitHub y descomprímelo.
2. Abre Terminal y entra en la carpeta descomprimida (la que contiene `index.html`).
3. Ejecuta una vez el preparador para descargar la mascota y dejarla disponible sin conexión:

```bash
bash preparar-pwa.sh
```

4. Inicia el servidor local:

```bash
python3 -m http.server 8000
```

5. En Chrome abre http://localhost:8000
6. Espera unos segundos y recarga una vez para confirmar que el Service Worker quedó activo.
7. En el menú de Chrome elige **Instalar Un Caracol** o **Guardar y compartir → Instalar página como aplicación**, según la versión del navegador.

No cierres Terminal mientras pruebas la aplicación.

## Probar el modo sin conexión

Después de que la página haya cargado y el Service Worker esté activo:
- desconecta temporalmente el Wi-Fi, o
- abre las herramientas de desarrollo de Chrome, pestaña Network, y selecciona Offline;
- recarga la página y comprueba que se abre la actividad y que aparecen los tutoriales, la mascota y los sonidos.

La primera carga debe realizarse con conexión para que el navegador descargue los recursos.

## iPhone y iPad

Safari requiere que la PWA se sirva desde una dirección HTTPS para instalarla en iPhone/iPad. Esta copia se puede probar en Mac mediante localhost; para la prueba en iPhone prepararemos una dirección HTTPS de ensayo independiente, sin tocar la web oficial.

En iPhone, una vez disponible esa dirección: Safari → Compartir → Agregar a pantalla de inicio.

## Alcance y cautelas

- Esta es una prueba técnica de instalación y caché, no una validación pedagógica nueva.
- No se modifica ni se guarda el progreso entre sesiones; la lógica original permanece intacta.
- El video de YouTube necesita Internet.
- La música y los efectos están incluidos en el HTML original.
- La caché tiene un prefijo exclusivo y el Service Worker solo intercepta recursos dentro de su propio ámbito.
- Para actualizar recursos en futuras versiones se debe incrementar la versión de caché en `sw.js`.

## Archivos añadidos

- `manifest.webmanifest`
- `sw.js`
- `pwa-register.js`
- `icons/icon-192.png`
- `icons/icon-512.png`
- `preparar-pwa.sh` (descarga la mascota y cambia su referencia a un archivo local en esta copia experimental)

## Verificación

El flujo de empaquetado valida el manifiesto, los archivos esenciales y la sintaxis del Service Worker antes de entregar el ZIP.
