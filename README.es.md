<p align="center"><img src="./docs/icon.svg" width="104" height="104" alt="ExplorerWebP"></p>

<h1 align="center">ExplorerWebP</h1>

<p align="center">Convierte imágenes a WebP desde el Explorador de archivos de Windows.</p>

<p align="center"><a href="./README.md"><img src="./docs/en.svg" alt="Read in English" align="middle"></a> &nbsp; <strong>✓ Español</strong></p>

<p align="center">
  <a href="https://github.com/stranno/ExplorerWebP/releases/download/v1.1.0/ExplorerWebP-v1.1.0.zip"><strong>↓ Descargar ZIP</strong></a>
  &nbsp; · &nbsp; <a href="#configuración">Configuración</a>
  &nbsp; · &nbsp; <a href="#desinstalar">Desinstalar</a>
</p>

Selecciona una o varias imágenes, haz clic derecho y elige **Convertir a WebP**. En Windows 11, abre primero **Mostrar más opciones**.

## Instalación

Conserva la carpeta `docs` junto al script. El Explorador carga el icono desde `docs/icon.ico`. Para actualizar desde v1.0.0, guarda tus ajustes personalizados, actualiza los archivos, recupera tus ajustes y vuelve a ejecutar `-Install`. Puedes hacerlo sin desinstalar la versión anterior.

Necesitas Windows PowerShell 5 e ImageMagick 7 en el PATH. Comprueba que funciona con `magick -version`. Extrae el ZIP en `C:\github\ExplorerWebP` y ejecuta el siguiente comando sin permisos de administrador.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\github\ExplorerWebP\ExplorerWebP.ps1" -Install
```

El Explorador ejecuta el script una vez por cada archivo que Windows reconoce como imagen. Si seleccionas más de 15 archivos y el comando desaparece, prueba con grupos más pequeños.

## Configuración

Edita [ExplorerWebP.ps1](ExplorerWebP.ps1) y guárdalo en UTF-8 con BOM. La calidad y los límites se aplican en la siguiente conversión.

| Variable | Valor inicial | Función |
| --- | ---: | --- |
| `$Quality` | 85 | Calidad WebP de 1 a 100 |
| `$MaxWidth` | 1920 | Ancho máximo en píxeles |
| `$MaxHeight` | 1920 | Alto máximo en píxeles |

El valor cero desactiva el límite correspondiente. Para limitar solo el ancho a 1200 píxeles, usa 1200 y 0. Para conservar el tamaño original, usa 0 en ambos.

El script corrige la orientación antes de redimensionar, conserva las proporciones y nunca amplía la imagen. Solo convierte el primer fotograma o la primera página. Cada copia se guarda junto al original como `foto.webp`, `foto (2).webp` y así sucesivamente, sin sobrescribir archivos.

Con `$Language = 'auto'`, el menú y los mensajes aparecen en español si Windows está en español y en inglés en los demás casos. Puedes elegir `'es'` o `'en'`. Vuelve a ejecutar `-Install` para actualizar el idioma del menú.

## Desinstalar

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\github\ExplorerWebP\ExplorerWebP.ps1" -Uninstall
```

El comando elimina la opción del menú de tu usuario. Después puedes borrar el script o moverlo y volver a instalarlo.
