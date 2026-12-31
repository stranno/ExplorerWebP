<p align="center"><img src="./docs/icon.svg" width="104" height="104" alt="ExplorerWebP"></p>

<h1 align="center">ExplorerWebP</h1>

<p align="center">Convert images to WebP from Windows File Explorer.</p>

<p align="center"><strong>✓ English</strong> &nbsp; <a href="./README.es.md"><img src="./docs/es.svg" alt="Leer en español" align="middle"></a></p>

<p align="center">
  <a href="https://github.com/stranno/ExplorerWebP/releases/download/v1.1.0/ExplorerWebP-v1.1.0.zip"><strong>↓ Download ZIP</strong></a>
  &nbsp; · &nbsp; <a href="#settings">Settings</a>
  &nbsp; · &nbsp; <a href="#uninstall">Uninstall</a>
</p>

Right-click one or more images in Windows File Explorer and choose **Convert to WebP** (or **Convertir a WebP** on Spanish systems). On Windows 11, open **Show more options** first.

## Install

Keep the `docs` folder next to the script. File Explorer loads `docs/icon.ico` from there. To upgrade from v1.0.0, save any custom settings, update the files, restore your settings and run `-Install` again. You can skip uninstalling.

Use Windows PowerShell 5 with ImageMagick 7 on PATH. Run `magick -version` to check the installation. Extract the ZIP to `C:\github\ExplorerWebP` and run this command as your regular user.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\github\ExplorerWebP\ExplorerWebP.ps1" -Install
```

Explorer runs the script once per selected image. The command appears for file types Windows recognizes as images. Windows may hide it for selections larger than 15 files. Use smaller batches in that case.

## Settings

Edit the settings at the top of [ExplorerWebP.ps1](ExplorerWebP.ps1). Changes take effect on the next conversion.

| Setting | Default | Meaning |
| --- | ---: | --- |
| `$Quality` | 85 | WebP quality from 1 to 100 |
| `$MaxWidth` | 1920 | Maximum width in pixels |
| `$MaxHeight` | 1920 | Maximum height in pixels |

Set either dimension to zero to ignore it. Set both to zero to keep the original dimensions. For a width limit of 1200 pixels, use 1200 and 0.

The script applies orientation metadata before resizing, preserves aspect ratio and never enlarges an image. It converts only the first frame or page. Output appears beside the original as `photo.webp`, then `photo (2).webp` and so on. Existing files are preserved.

The default `$Language = 'auto'` uses Spanish on Spanish Windows installations and English elsewhere. Set it to `'en'` or `'es'` to override it. Save the script as UTF-8 with BOM and rerun `-Install` after changing the menu language.

## Uninstall

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\github\ExplorerWebP\ExplorerWebP.ps1" -Uninstall
```

This removes the current user's menu entry. You can then delete the script or move it and run the install command again.
