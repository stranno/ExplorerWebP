## ExplorerWebP 1.2.0

Install from any folder without Git, a developer workspace or administrator rights.

1. Make sure ImageMagick 7 is on PATH. Run `magick -version` to check.
2. Download [Source code (zip)](https://github.com/stranno/ExplorerWebP/archive/refs/tags/v1.2.0.zip) and extract the whole archive.
3. Double-click **Install.cmd** in the extracted folder. After a successful installation, you can delete the download and extracted files.

The script, icon and uninstaller live in `%LOCALAPPDATA%\\ExplorerWebP`. Edit **Settings.ps1** there to adjust quality, dimensions and language. Run **Uninstall.cmd** there to remove the menu entry and installed files while keeping your settings.

Upgrading from 1.0 or 1.1? Copy any custom values from your old script to Settings.ps1 once before deleting the old folder. Future updates preserve that file.
