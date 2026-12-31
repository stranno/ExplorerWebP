#requires -Version 5.0
param([switch]$Install, [switch]$Uninstall, [switch]$Explorer, [string]$Path)

# Edit these settings and save. Zero disables a dimension limit.
$Quality = 85
$MaxWidth = 1920
$MaxHeight = 1920

$Language = 'auto'  # auto, en or es. Run -Install again to update the menu label.

$ErrorActionPreference = 'Stop'
if ($Language -eq 'auto') { $Language = (Get-UICulture).TwoLetterISOLanguageName }
if ($Language -eq 'es') {
    $label = 'Convertir a WebP'
    $installed = 'Se ha añadido «Convertir a WebP» al menú del usuario actual.'
    $usage = 'Usa -Install, -Uninstall o -Path <imagen>.'
    $invalid = 'Indica una calidad de 1 a 100 y dimensiones iguales o superiores a cero.'
    $failed = 'Error de ImageMagick (código {0}).'
    $missing = 'No se encontró magick.exe en PATH. Instala ImageMagick 7.'
} else {
    $label = 'Convert to WebP'
    $installed = 'Installed Convert to WebP for the current user.'
    $usage = 'Use -Install, -Uninstall or -Path <image>.'
    $invalid = 'Use quality 1-100 and non-negative dimensions.'
    $failed = 'ImageMagick failed (exit code {0}).'
    $missing = 'Cannot find magick.exe on PATH. Install ImageMagick 7.'
}
$key = 'HKCU:\Software\Classes\SystemFileAssociations\image\shell\ExplorerWebP'
try {
    if ($Uninstall) {
        if (Test-Path -LiteralPath $key) {
            Remove-Item -LiteralPath $key -Recurse -Force
        }
        return
    }

    $magick = (Get-Command magick.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1).Source
    if (!$magick) { throw $missing }
    if ($Install) {
        $icon = Join-Path $PSScriptRoot 'docs/icon.ico'
        if (!(Test-Path -LiteralPath $icon -PathType Leaf)) {
            if ($Language -eq 'es') { throw "Falta el icono. Extrae el ZIP completo. $icon" }
            throw "Missing icon. Extract the entire ZIP. $icon"
        }
        # Explorer runs the Document verb once per selected image.
        $command = '"{0}\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -File "{1}" -Explorer -Path "%1"' -f $env:SystemRoot, $PSCommandPath
        New-Item -Path "$key\command" -Force | Out-Null
        Set-Item -LiteralPath "$key\command" -Value $command
        Set-ItemProperty -LiteralPath $key -Name MultiSelectModel -Value 'Document'
        Set-ItemProperty -LiteralPath $key -Name MUIVerb -Value $label
        Set-ItemProperty -LiteralPath $key -Name Icon -Value ('"{0}",0' -f $icon)
        Write-Output $installed
        return
    }

    if (!$Path) { throw $usage }
    if ($Quality -lt 1 -or $Quality -gt 100 -or $MaxWidth -lt 0 -or $MaxHeight -lt 0) {
        throw $invalid
    }

    $file = Get-Item -LiteralPath $Path
    $options = @()
    if ($MaxWidth -or $MaxHeight) {
        $width = if ($MaxWidth) { $MaxWidth } else { '' }
        $height = if ($MaxHeight) { $MaxHeight } else { '' }
        $options = @('-resize', "$($width)x$($height)>")
    }

    # Publish only complete files. File.Move never replaces an existing image.
    $temp = [IO.Path]::Combine($file.DirectoryName, [guid]::NewGuid().ToString() + '.webp')
    try {
        & $magick "$($file.FullName)[0]" -auto-orient @options -quality $Quality $temp
        if ($LASTEXITCODE -ne 0) { throw ($failed -f $LASTEXITCODE) }
        for ($i = 1; ; $i++) {
            $suffix = if ($i -eq 1) { '' } else { " ($i)" }
            $outputPath = [IO.Path]::Combine($file.DirectoryName, "$($file.BaseName)$suffix.webp")
            try {
                [IO.File]::Move($temp, $outputPath)
                Write-Output $outputPath
                break
            } catch [IO.IOException] {
                if (![IO.File]::Exists($outputPath)) { throw }
            }
        }
    } finally {
        [IO.File]::Delete($temp)
    }
} catch {
    if (!$Explorer) { throw }
    Add-Type -AssemblyName System.Windows.Forms
    [void][Windows.Forms.MessageBox]::Show(($Path + [Environment]::NewLine + $_.Exception.Message), 'ExplorerWebP')
    exit 1
}
