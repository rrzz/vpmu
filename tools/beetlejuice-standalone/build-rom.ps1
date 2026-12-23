# Builds Beetlejuice's set from the user's own update file (v2026.11.19.11.beetlejuice) with VPMU's ROM builder.
# The set goes in pinmame\roms; Unity's player for Windows (which VPMU does not ship) in plugins\vpmu\unity, read from
# Unity's own installer on Unity's server once the user agrees. The zip the builder writes is then unpacked into the set's
# folder (pinmame\roms\beetlej_261119) and deleted: VPMU runs a folder of the user's own as it is, and the game starts
# about 15 s sooner from a folder than from the zip (its first frame reads the 5 GB resources file).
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
$need = 19GB   # the zip and its unpacked folder, for a moment both
$free = (Get-PSDrive ([IO.Path]::GetPathRoot($top).Substring(0, 1))).Free
if ($free -lt $need) { "The set takes about 9 GB, and about 19 GB while it is built; this drive has {0:N1} GB free." -f ($free / 1GB); exit 1 }
$unity = Join-Path $top 'plugins\vpmu\unity'
New-Item -ItemType Directory -Force (Join-Path $top 'pinmame\roms') | Out-Null
$bargs = @('--build', $Update, '--out', (Join-Path $top 'pinmame\roms'), '--unity', $unity)
if (-not (Test-Path (Join-Path $unity '2022.3.36f1\UnityPlayer.dll'))) {
   ''
   "Beetlejuice runs on Unity 2022.3.36f1's player for Windows, which is not included. VPMU reads it out of Unity's own"
   "installer on Unity's server (download.unity3d.com): about 20 MB of it, kept in plugins\vpmu\unity."
   $a = Read-Host 'Fetch it from Unity now? (y/n)'
   if ($a -notmatch '^[yY]') { 'Not fetched: the set is not built.'; exit 1 }
   $bargs += '--download'
}
# VPMU.exe is a windowed program: waited for (& would not), its log in this window
$q = $bargs | ForEach-Object { '"' + $_ + '"' }
$p = Start-Process (Join-Path $top 'VPMU.exe') -ArgumentList $q -NoNewWindow -Wait -PassThru
if ($p.ExitCode -ne 0) { ''; "The build did not finish (exit $($p.ExitCode))."; exit 1 }
$zip = Join-Path $top 'pinmame\roms\beetlej_261119.zip'
$dir = Join-Path $top 'pinmame\roms\beetlej_261119'
''
'Unpacking the set into its folder (the game starts sooner from it)...'
if (Test-Path $dir) { [IO.Directory]::Delete($dir, $true) }   # an earlier build's
Add-Type -AssemblyName System.IO.Compression.FileSystem
[IO.Compression.ZipFile]::ExtractToDirectory($zip, $dir)
if (-not (Test-Path (Join-Path $dir 'game\code\uptest\version.txt'))) { "The set's folder is not complete: the zip is kept, $zip"; exit 1 }
[IO.File]::Delete($zip)
''; 'Done. Start the game with Play Beetlejuice.cmd.'
exit 0
