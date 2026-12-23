# Builds Beetlejuice's set from the user's own update file (v2026.11.19.11.beetlejuice) with VPMU's ROM builder.
# The set goes in pinmame\roms; Unity's player for Windows (which VPMU does not ship) in plugins\vpmu\unity, read from
# Unity's own installer on Unity's server once the user agrees.
param([string] $Update)
$ErrorActionPreference = 'Stop'
$top = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $Update) {
   Add-Type -AssemblyName System.Windows.Forms
   $d = New-Object System.Windows.Forms.OpenFileDialog
   $d.Title = "Choose Beetlejuice's update file (v2026.11.19.11.beetlejuice)"
   $d.Filter = 'Beetlejuice update (*.beetlejuice)|*.beetlejuice|All files (*.*)|*.*'
   if ($d.ShowDialog() -ne 'OK') { 'Nothing chosen.'; exit 2 }
   $Update = $d.FileName
}
$need = 10GB
$free = (Get-PSDrive ([IO.Path]::GetPathRoot($top).Substring(0, 1))).Free
if ($free -lt $need) { "The set needs about 9 GB; this drive has {0:N1} GB free." -f ($free / 1GB); exit 1 }
$unity = Join-Path $top 'plugins\vpmu\unity'
$bargs = @('--build', $Update, '--out', (Join-Path $top 'pinmame\roms'), '--unity', $unity)
if (-not (Test-Path (Join-Path $unity '2022.3.36f1\UnityPlayer.dll'))) {
   ''
   "Beetlejuice runs on Unity 2022.3.36f1's player for Windows, which is not included. VPMU reads it out of Unity's own"
   "installer on Unity's server (download.unity3d.com): about 20 MB of it, kept in plugins\vpmu\unity."
   $a = Read-Host 'Fetch it from Unity now? (y/n)'
   if ($a -notmatch '^[yY]') { 'Not fetched: the set is not built.'; exit 1 }
   $bargs += '--download'
}
& (Join-Path $top 'VPMU.exe') @bargs
if ($LASTEXITCODE -eq 0) { ''; 'Done. Start the game with Play Beetlejuice.cmd.' } else { ''; "The build did not finish (exit $LASTEXITCODE)." }
exit $LASTEXITCODE
