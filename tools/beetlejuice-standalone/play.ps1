# Starts the Beetlejuice table with this folder's VPX, its own settings (profile\player.ini, made from
# player.template.ini on the first start, with VPMU's path set to this folder's pinmame) and the set Build ROM.cmd made.
$ErrorActionPreference = 'Stop'
$top = Split-Path -Parent $MyInvocation.MyCommand.Path
$pm = Join-Path $top 'pinmame'
if (-not (Test-Path (Join-Path $pm 'roms\beetlej_261119.zip')) -and -not (Test-Path (Join-Path $pm 'roms\beetlej_261119'))) {
   "Beetlejuice's set is not built yet: run Build ROM.cmd first (it needs your v2026.11.19.11.beetlejuice update)."
   exit 1
}
$table = Get-ChildItem (Join-Path $top 'Tables') -Filter *.vpx | Select-Object -First 1
if (-not $table) { 'No table in Tables\.'; exit 1 }
$ini = Join-Path $top 'profile\player.ini'
New-Item -ItemType Directory -Force (Join-Path $top 'profile') | Out-Null
if (-not (Test-Path $ini)) {
   [IO.File]::WriteAllText($ini, (Get-Content -Raw (Join-Path $top 'player.template.ini')).Replace('@PINMAME@', $pm + '\'))   # no byte order mark
} else {
   # the folder may have moved: VPMU's path follows it
   $s = Get-Content -Raw $ini
   $s = [regex]::Replace($s, '(?m)^PinMAMEPath = .*$', "PinMAMEPath = $pm\")
   [IO.File]::WriteAllText($ini, $s)
}
Start-Process (Join-Path $top 'VPinballX_BGFX64.exe') -WorkingDirectory $top -ArgumentList `
   "-PrefPath `"$(Join-Path $top 'profile')`" -Ini `"$ini`" -Play `"$($table.FullName)`""
