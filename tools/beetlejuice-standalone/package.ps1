# Lays out the standalone Beetlejuice player (no game, no table): VPX trimmed to what a player needs, VPMU's plugin with
# the library and host built from this branch, VPMU's app (the ROM builder), the launchers and a first player.ini.
# CI runs it (.github/workflows/beetlejuice-standalone.yml); it runs the same on a desktop with the same four folders.
#   -Vpx    VPX 10.9.0 7447's release, unpacked
#   -Vpmu   VPMU 1.3.0's Windows package, unpacked (its top folder or the one above it)
#   -Build  the library's build output (vpmu64.dll, spooky_host.exe)
#   -App    the app's build output (VPMU.exe)
#   -Out    the package's folder (made; must not exist yet)
param(
   [Parameter(Mandatory)] [string] $Vpx,
   [Parameter(Mandatory)] [string] $Vpmu,
   [Parameter(Mandatory)] [string] $Build,
   [Parameter(Mandatory)] [string] $App,
   [Parameter(Mandatory)] [string] $Out
)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
if (Test-Path $Out) { throw "$Out exists already" }
if (-not (Test-Path (Join-Path $Vpmu 'plugins'))) { $Vpmu = (Get-ChildItem $Vpmu -Directory | Select-Object -First 1).FullName }
New-Item -ItemType Directory -Force $Out | Out-Null

# VPX: the player and its own files, without the debug symbols, the editor's sample tables, the docs and the plugins
# this table does not use (the classic PinMAME plugin among them: VPMU's takes its place)
$skip = @('VPinballX_BGFX64.pdb', 'docs', 'plugins')
Get-ChildItem $Vpx | Where-Object { $skip -notcontains $_.Name } | Copy-Item -Destination $Out -Recurse
foreach ($f in 'blankTable.vpz', 'exampleTable.vpz') { $p = Join-Path $Out "assets\$f"; if (Test-Path $p) { [IO.Directory]::Delete($p, $true) } }   # each a folder (an unpacked table)
foreach ($p in 'b2s', 'nixie') { Copy-Item (Join-Path $Vpx "plugins\$p") (Join-Path $Out "plugins\$p") -Recurse }

# VPMU's plugin: the released plugin, its plugin.cfg and ANGLE; the library and host built here. No P-ROC files
$pv = Join-Path $Out 'plugins\vpmu'
New-Item -ItemType Directory -Force $pv | Out-Null
foreach ($f in 'plugin-vpmu64.dll', 'plugin.cfg', 'libEGL.dll', 'libGLESv2.dll', 'ANGLE-NOTICES.txt') { Copy-Item (Join-Path $Vpmu "plugins\vpmu\$f") $pv }
foreach ($f in 'vpmu64.dll', 'spooky_host.exe') { Copy-Item (Join-Path $Build $f) $pv }
Copy-Item (Join-Path $App 'VPMU.exe') $Out
foreach ($f in 'LICENSE', 'THIRD_PARTY_NOTICES.md') { Copy-Item (Join-Path $Vpmu $f) (Join-Path $Out "VPMU-$f") }

# where the set goes (Build ROM.cmd), the table (assemble.ps1) and VPX's settings (Play Beetlejuice.cmd)
foreach ($d in 'pinmame\roms', 'Tables', 'profile') { New-Item -ItemType Directory -Force (Join-Path $Out $d) | Out-Null }
foreach ($f in 'Build ROM.cmd', 'build-rom.ps1', 'Play Beetlejuice.cmd', 'play.ps1', 'player.template.ini', 'README.txt') {
   Copy-Item (Join-Path $here $f) $Out
}
"{0:N0} MB in {1}" -f ((Get-ChildItem $Out -Recurse -File | Measure-Object Length -Sum).Sum / 1MB), $Out
