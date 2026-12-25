$ErrorActionPreference = 'Stop'
$app = Join-Path $PSScriptRoot 'Project365.html'
$launcher = Join-Path $PSScriptRoot 'Start-Project-365.ps1'
if (-not (Test-Path -LiteralPath $app -PathType Leaf)) { throw 'Project365.html was not found.' }
if (-not (Test-Path -LiteralPath $launcher -PathType Leaf)) { throw 'Start-Project-365.ps1 was not found.' }

# Keep a normal browser window so the Windows taskbar and window controls remain visible.
$edgeCandidates = @()
$programFilesX86 = [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')
if ($programFilesX86) {
  $edgeCandidates += (Join-Path $programFilesX86 'Microsoft\Edge\Application\msedge.exe')
}
if ($env:ProgramFiles) {
  $edgeCandidates += (Join-Path $env:ProgramFiles 'Microsoft\Edge\Application\msedge.exe')
}
if ($env:LOCALAPPDATA) {
  $edgeCandidates += (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\Application\msedge.exe')
}
$edgePath = $edgeCandidates | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1

$desktop = [Environment]::GetFolderPath('Desktop')
$linkPath = Join-Path $desktop 'PROJECT 365.lnk'
$wsh = New-Object -ComObject WScript.Shell
$link = $wsh.CreateShortcut($linkPath)

if ($edgePath) {
  $appPath = (Resolve-Path -LiteralPath $app).Path
  $appUri = ([System.Uri]::new($appPath)).AbsoluteUri
  $link.TargetPath = $edgePath
  $link.Arguments = '--new-window --start-maximized ' + $appUri
  $link.IconLocation = $edgePath + ',0'
} else {
  $link.TargetPath = $app
}
$link.WorkingDirectory = $PSScriptRoot
$link.WindowStyle = 1
$link.Description = 'PROJECT 365 bodyweight training tracker'
$link.Save()
Write-Host 'Desktop shortcut created: PROJECT 365' -ForegroundColor Green
