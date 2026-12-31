<p align="center"><img src="./docs/icon.svg" width="104" height="104" alt="ExplorerWebP"></p>

<h1 align="center">ExplorerWebP</h1>

<p align="center">Convierte imágenes a WebP desde el Explorador de archivos de Windows.</p>

<p align="center"><a href="./README.md"><img src="./docs/en.svg" alt="Read in English" align="middle"></a> &nbsp; <strong>✓ Español</strong></p>

<p align="center">
  <a href="https://github.com/stranno/ExplorerWebP/archive/refs/tags/v1.2.0.zip"><strong>↓ Descargar ZIP</strong></a>
  &nbsp; · &nbsp; <a href="#configuración">Configuración</a>
  &nbsp; · &nbsp; <a href="#desinstalar">Desinstalar</a>
</p>

Selecciona una o varias imágenes, haz clic derecho y elige **Convertir a WebP**. En Windows 11, abre primero **Mostrar más opciones**.

## Instalación y actualización

1. En Windows PowerShell 5, comprueba que ImageMagick 7 está en el PATH con `magick -version`.
2. Descarga el ZIP y extrae **todo su contenido** en cualquier carpeta.
3. Haz doble clic en **Install.cmd**. No necesitas Git ni permisos de administrador.

Cuando termine la instalación, puedes borrar el ZIP y la carpeta extraída. El programa y su icono se guardan en `%LOCALAPPDATA%\ExplorerWebP`.

Para actualizar, repite los mismos pasos. Si personalizaste la versión 1.0 o 1.1, copia una vez los valores del script anterior a `Settings.ps1` antes de borrar la carpeta antigua. Las siguientes actualizaciones conservarán ese archivo.

## Configuración

Pulsa **Win + R**, escribe `%LOCALAPPDATA%\ExplorerWebP` y abre **Settings.ps1** con el Bloc de notas. La calidad y los límites se aplican en la siguiente conversión.

| Variable | Valor inicial | Función |
| --- | ---: | --- |
| `$Quality` | 85 | Calidad WebP de 1 a 100 |
| `$MaxWidth` | 1920 | Ancho máximo en píxeles |
| `$MaxHeight` | 1920 | Alto máximo en píxeles |

El valor cero desactiva el límite correspondiente. Para limitar solo el ancho a 1200 píxeles, usa 1200 y 0. Para conservar el tamaño original, usa 0 en ambos.

El script corrige la orientación antes de redimensionar, conserva las proporciones y nunca amplía la imagen. Solo convierte el primer fotograma o la primera página. Cada copia se guarda junto al original como `foto.webp`, `foto (2).webp` y así sucesivamente, sin sobrescribir archivos.

Con `$Language = 'auto'`, el menú y los mensajes aparecen en español si Windows está en español y en inglés en los demás casos. Puedes elegir `'es'` o `'en'`. Para cambiar también el idioma del menú, ejecuta este comando en PowerShell.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$env:LOCALAPPDATA\ExplorerWebP\ExplorerWebP.ps1" -Install
```

## Desinstalar

Abre `%LOCALAPPDATA%\ExplorerWebP` y haz doble clic en **Uninstall.cmd**. Se eliminan la opción del menú, el script, el icono y el desinstalador. Si prefieres descartar tus ajustes, borra también `Settings.ps1`.
