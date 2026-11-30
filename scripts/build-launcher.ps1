# Builds the launcher (launcher\Launcher.cs) into target\launcher\Fixik.exe with the C# compiler of the
# .NET Framework that Windows 10 and 11 have; nothing to install.
#   .\scripts\build-launcher.ps1
#   .\scripts\build-launcher.ps1 -Package     also builds victory.exe (profile dist: one optimized unit, x86-64-v3; without this PC's paths in it)
#                                             and puts both, a README.txt and the licence into
#                                             target\fixik-windows-x64 and its .zip
param([switch]$Package)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
if (-not (Test-Path $csc)) { throw "No $csc (the .NET Framework 4 compiler)." }
$out = Join-Path $repo 'target\launcher'
New-Item -ItemType Directory -Force $out | Out-Null
$iconPath = Join-Path $out 'Fixik.ico'
Add-Type -AssemblyName System.Drawing
$bitmap = New-Object System.Drawing.Bitmap 64, 64
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.Clear([System.Drawing.Color]::Transparent)
$round = New-Object System.Drawing.Drawing2D.GraphicsPath
$round.AddArc(4, 4, 56, 56, 180, 90)
$round.AddArc(4, 4, 56, 56, 270, 90)
$round.AddArc(4, 4, 56, 56, 0, 90)
$round.AddArc(4, 4, 56, 56, 90, 90)
$round.CloseFigure()
$back = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 18, 27, 44))
$graphics.FillPath($back, $round)
$white = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 235, 244, 255))
$cyan = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 49, 220, 199))
# Geometric F mark: bold, legible at small sizes, with a turquoise accent.
$graphics.FillRectangle($white, 15, 15, 9, 36)
$graphics.FillRectangle($white, 15, 15, 34, 9)
$graphics.FillRectangle($white, 15, 29, 26, 8)
$graphics.FillPolygon($cyan, @([System.Drawing.Point]::new(39, 38), [System.Drawing.Point]::new(50, 38), [System.Drawing.Point]::new(39, 51)))
$hIcon = $bitmap.GetHicon()
$icon = [System.Drawing.Icon]::FromHandle($hIcon)
$iconStream = [System.IO.File]::Create($iconPath)
$icon.Save($iconStream)
$iconStream.Dispose()
$icon.Dispose()
$graphics.Dispose()
$bitmap.Dispose()
$back.Dispose()
$white.Dispose()
$cyan.Dispose()
$round.Dispose()
$exe = Join-Path $out 'Fixik.exe'
& $csc -nologo -target:winexe -platform:x64 -optimize+ "-win32icon:$iconPath" "-out:$exe" -r:System.dll -r:System.Drawing.dll -r:System.Windows.Forms.dll (Join-Path $repo 'launcher\Launcher.cs')
if ($LASTEXITCODE -ne 0) { throw 'the launcher did not compile' }
"built $exe"
if ($Package) {
    # The layer, built here so that no path of this PC is left in the program (the compiler writes source paths
    # into it for its error messages): into a target folder of its own, so the usual one keeps its build.
    $env:RUSTFLAGS = "--remap-path-prefix=$($env:USERPROFILE)=~ --remap-path-prefix=$repo=. -C target-cpu=x86-64-v3"
    Push-Location $repo
    # (cargo writes its progress to the error stream: that must not end this script)
    $ErrorActionPreference = 'Continue'
    try { & cargo build --profile dist --locked -p victory --target-dir (Join-Path $repo 'target\dist'); $built = $LASTEXITCODE }
    finally { Pop-Location; Remove-Item Env:RUSTFLAGS; $ErrorActionPreference = 'Stop' }
    if ($built -ne 0) { throw 'the layer did not build' }
    $victory = Join-Path $repo 'target\dist\dist\victory.exe'
    $dir = Join-Path $repo 'target\fixik-windows-x64'
    Remove-Item -Recurse -Force $dir -ErrorAction SilentlyContinue
    New-Item -ItemType Directory -Force $dir | Out-Null
    Copy-Item $exe, $victory $dir
    Copy-Item (Join-Path $repo 'launcher\README.txt') $dir
    Copy-Item (Join-Path $repo 'LICENSE') $dir
    # Windows-10-Patch: the Agility SDK runtime beside victory.exe (see apps\victory\src\agility.rs)
    $agility = Join-Path $repo 'agility\D3D12'
    if (Test-Path $agility) { Copy-Item -Recurse $agility $dir }
    $zip = "$dir.zip"
    Remove-Item $zip -ErrorAction SilentlyContinue
    Compress-Archive -Path (Join-Path $dir '*') -DestinationPath $zip
    Get-ChildItem $dir, $zip | ForEach-Object { '{0,12:N0}  {1}  {2}' -f $_.Length, (Get-FileHash $_.FullName -Algorithm SHA256).Hash, $_.Name }
}
