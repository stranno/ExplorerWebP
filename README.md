# ExplorerWebP

Right-click one or more images in Windows File Explorer and choose **Convert to WebP**. On Windows 11, open **Show more options** first.

## Install

Use Windows PowerShell 5 with ImageMagick 7 on PATH. Run `magick -version` to check the installation. Keep the script in its permanent location and run this command as your regular user.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\github\ExplorerWebP\ExplorerWebP.ps1" -Install
```

Explorer runs the script once per selected image. The command appears for file types Windows recognizes as images. Windows may hide it for selections larger than 15 files. Use smaller batches in that case.

## Settings

Edit the three values at the top of [ExplorerWebP.ps1](ExplorerWebP.ps1). Changes take effect on the next conversion.

| Setting | Default | Meaning |
| --- | ---: | --- |
| `$Quality` | 85 | WebP quality from 1 to 100 |
| `$MaxWidth` | 1920 | Maximum width in pixels |
| `$MaxHeight` | 1920 | Maximum height in pixels |

Set either dimension to zero to ignore it. Set both to zero to keep the original dimensions. For a width limit of 1200 pixels, use 1200 and 0.

The script applies orientation metadata before resizing, preserves aspect ratio and never enlarges an image. It converts only the first frame or page. Output appears beside the original as `photo.webp`, then `photo (2).webp` and so on. Existing files are preserved.

## Remove the menu entry

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\github\ExplorerWebP\ExplorerWebP.ps1" -Uninstall
```

This removes the current user's menu entry. You can then delete the script or move it and run the install command again.
