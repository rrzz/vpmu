# Starts the Beetlejuice table with this folder's VPX, its own settings (profile\player.ini, made from
# player.template.ini on the first start, with VPMU's path set to this folder's pinmame) and the set Build ROM.cmd made.
$ErrorActionPreference = 'Stop'
$top = Split-Path -Parent $MyInvocation.MyCommand.Path
$pm = Join-Path $top 'pinmame'
if (-not (Test-Path (Join-Path $pm 'roms\beetlej_261119.zip')) -and -not (Test-Path (Join-Path $pm 'roms\beetlej_261119'))) {
   # the set is built first when the update is in this folder
   if (-not (Get-ChildItem $top -Filter *.beetlejuice -File)) {
      "Beetlejuice's set is not built yet. Put your update file (v2026.11.19.11.beetlejuice) in this folder,"
      "$top, and start this again (or run Build ROM.cmd)."
      exit 1
   }
   "Beetlejuice's set is not built yet: building it from the update in this folder first."
   & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $top 'build-rom.ps1')
   if ($LASTEXITCODE -ne 0) { exit 1 }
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
