# Un Caracol — PWA basada en la versión publicada

Esta rama experimental parte del código fuente recuperado de la captura de la página publicada el 7 de diciembre de 2026 y reconstruido como HTML de aplicación. No modifica la rama `main`, la publicación oficial ni `pwa-experimental`.

## Base de la actividad

- Cinco niveles progresivos.
- Umbral de avance igual o superior al 80%.
- Se conservan la interfaz, las animaciones, los mensajes, las guías, los sonidos y la lógica pedagógica de la versión capturada.
- El tutorial móvil utiliza el recurso local del repositorio.

## Integración PWA

- `manifest.webmanifest` e iconos de instalación.
- `pwa-register.js` registra el Service Worker.
- `sw.js` precarga los archivos principales y los tutoriales locales.
- La mascota alojada externamente se almacena en caché como recurso opcional para permitir su uso sin conexión.
- La caché utiliza el prefijo exclusivo `un-caracol-pwa-` y esta versión usa el identificador `v2`.

## Prueba local

1. Descarga esta rama y descomprime el ZIP.
2. Desde la carpeta del proyecto, ejecuta:
   ```bash
   python3 -m http.server 8000
   ```
3. Abre `http://localhost:8000` en Chrome.
4. Espera a que se registre el Service Worker y recarga la página.
5. Prueba la instalación y, después de la primera carga, el funcionamiento sin conexión.

La primera instalación requiere conexión para descargar y guardar los recursos. El video externo requiere Internet.

## Alcance

Esta rama es una base de ensayo. La creación y la revisión del código no sustituyen las pruebas funcionales en Chrome de escritorio, Chrome en Android y Safari en iPhone. No se debe publicar ni fusionar con `main` hasta completar esas pruebas.
