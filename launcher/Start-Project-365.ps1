$ErrorActionPreference = 'Stop'
$app = Join-Path $PSScriptRoot 'Project365.html'
if (-not (Test-Path -LiteralPath $app -PathType Leaf)) {
  throw 'Project365.html was not found next to the launcher.'
}

# Open in a standard maximized browser window, never kiosk/fullscreen/app mode.
# Select-Object returns one path as a scalar string. Do not index it with [0],
# because that would select only the first character of the path in PowerShell.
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

$appPath = (Resolve-Path -LiteralPath $app).Path
$uri = ([System.Uri]::new($appPath)).AbsoluteUri

if ($edgePath) {
  Start-Process -FilePath $edgePath -ArgumentList @('--new-window', '--start-maximized', $uri) -WindowStyle Normal
} else {
  # Use Windows' registered default browser if Edge is installed elsewhere/absent.
  Start-Process -FilePath $uri -WindowStyle Normal
}
