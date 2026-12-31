## ExplorerWebP 1.1.0

The **Convert to WebP** command now has its own icon. The landscape line continues into an arrow, matching the artwork in both README files.

- Includes the editable SVG, a transparent 512 px PNG and a Windows ICO with ten sizes from 16 to 256 px.
- Registers the icon for the current user. Uninstalling removes the menu entry and its icon registration together.
- Keeps the existing conversion settings and behavior.

### Install or update

Download [Source code (zip)](https://github.com/stranno/ExplorerWebP/archive/refs/tags/v1.1.0.zip) and extract the contents of the top-level folder into `C:\github\ExplorerWebP`. Keep the docs folder beside the script. If you edited the previous script, save your settings first and reapply them to the new copy. Run the following in Windows PowerShell with ImageMagick 7 on PATH.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\github\ExplorerWebP\ExplorerWebP.ps1" -Install
```

On Windows 11, open **Show more options** to see the command. No administrator rights are needed.
