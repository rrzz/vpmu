# Adds the table to the standalone package (the CI artifact, unpacked) and zips it: done on a desktop, never in CI,
# so the table is not on GitHub. The table is the CinemaGI build with its VPMU 1.3 sidecar script and its backglass,
# all under one name (VPX loads a .vbs and a .directb2s of the table's name beside it).
#   -Package  the unpacked artifact (Beetlejuice-VPMU-standalone)
#   -Table    the table's .vpx; its .vbs and .directb2s are taken from beside it, of its name
#   -Zip      the zip to write (left out: no zip)
param(
   [Parameter(Mandatory)] [string] $Package,
   [Parameter(Mandatory)] [string] $Table,
   [string] $Zip,
   [string] $Name = 'Beetlejuice (VPMU)'
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path (Join-Path $Package 'VPinballX_BGFX64.exe'))) { throw "$Package is not the standalone package" }
$src = [IO.Path]::ChangeExtension($Table, $null).TrimEnd('.')
$vbs = "$src.vbs"
if (-not (Test-Path $vbs)) { throw "no ${vbs}: the table needs its VPMU 1.3 script beside it" }
$t = Join-Path $Package 'Tables'
New-Item -ItemType Directory -Force $t | Out-Null   # an artifact keeps no empty folder
Get-ChildItem $t -File -ErrorAction SilentlyContinue | Remove-Item
Copy-Item $Table (Join-Path $t "$Name.vpx")
Copy-Item $vbs (Join-Path $t "$Name.vbs")
if (Test-Path "$src.directb2s") { Copy-Item "$src.directb2s" (Join-Path $t "$Name.directb2s") }
"{0:N0} MB in {1}" -f ((Get-ChildItem $Package -Recurse -File | Measure-Object Length -Sum).Sum / 1MB), $Package
if ($Zip) {
   if (Test-Path $Zip) { Remove-Item $Zip }
   # each file named with forward slashes: Windows PowerShell's Compress-Archive and its .NET's CreateFromDirectory put
   # backslashes in the paths, which other unzippers misread
   Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
   $root = (Resolve-Path $Package).Path.TrimEnd('\')
   $top = Split-Path -Leaf $root
   $z = [IO.Compression.ZipFile]::Open($Zip, 'Create')
   try {
      foreach ($i in Get-ChildItem $root -Recurse -Force) {
         $rel = $top + '/' + $i.FullName.Substring($root.Length + 1).Replace('\', '/')
         if ($i.PSIsContainer) { if (-not (Get-ChildItem $i.FullName -Force)) { [void]$z.CreateEntry($rel + '/') } }
         else { [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($z, $i.FullName, $rel, 'Optimal') }
      }
   } finally { $z.Dispose() }
   "{0:N0} MB: {1}" -f ((Get-Item $Zip).Length / 1MB), $Zip
}
