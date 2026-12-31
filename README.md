<p align="center"><img src="./docs/icon.svg" width="104" height="104" alt="ExplorerWebP"></p>

<h1 align="center">ExplorerWebP</h1>

<p align="center">Convert images to WebP from Windows File Explorer.</p>

<p align="center"><strong>✓ English</strong> &nbsp; <a href="./README.es.md"><img src="./docs/es.svg" alt="Leer en español" align="middle"></a></p>

<p align="center">
  <a href="https://github.com/stranno/ExplorerWebP/archive/refs/tags/v1.2.1.zip"><strong>↓ Download ZIP</strong></a>
  &nbsp; · &nbsp; <a href="#settings">Settings</a>
  &nbsp; · &nbsp; <a href="#uninstall">Uninstall</a>
</p>

Right-click one or more images in Windows File Explorer and choose **Convert to WebP** (or **Convertir a WebP** on Spanish systems). On Windows 11, open **Show more options** first.

## Install or update

1. Use Windows PowerShell 5 and check that ImageMagick 7 is on PATH with `magick -version`.
2. Download the ZIP and **extract all files** to any folder.
3. Double-click **Install.cmd**. No Git or administrator rights are required.

After a successful installation, you can delete the ZIP and extracted folder. The program and its icon are installed in `%LOCALAPPDATA%\ExplorerWebP`.

To update, repeat the same steps. If you customized version 1.0 or 1.1, copy your values from the old script to `Settings.ps1` once before deleting the old folder. Future updates preserve this file.

## Settings

Press **Win + R**, enter `%LOCALAPPDATA%\ExplorerWebP` and open **Settings.ps1** in Notepad. Quality and dimension changes take effect on the next conversion.

| Setting | Default | Meaning |
| --- | ---: | --- |
| `$Quality` | 85 | WebP quality from 1 to 100 |
| `$MaxWidth` | 1920 | Maximum width in pixels |
| `$MaxHeight` | 1920 | Maximum height in pixels |

Set either dimension to zero to ignore it. Set both to zero to keep the original dimensions. For a width limit of 1200 pixels, use 1200 and 0.

The script applies orientation metadata before resizing, preserves aspect ratio and never enlarges an image. It converts only the first frame or page. Output appears beside the original as `photo.webp`, then `photo (2).webp` and so on. Existing files are preserved.

The default `$Language = 'auto'` uses Spanish on Spanish Windows installations and English elsewhere. Set it to `'en'` or `'es'` to override it. To update the menu language too, run this command in PowerShell.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$env:LOCALAPPDATA\ExplorerWebP\ExplorerWebP.ps1" -Install
```

## Uninstall

Open `%LOCALAPPDATA%\ExplorerWebP` and double-click **Uninstall.cmd**. This removes the menu entry, script, icon and uninstaller. Delete `Settings.ps1` too if you want to discard your preferences.
