param(
  [string[]]$Theme,
  [switch]$List
)

$ErrorActionPreference = 'Stop'
$RepoUrl = 'https://github.com/meongnium/antigravity-themes.git'
$DestDir = Join-Path $env:USERPROFILE '.gemini\config\plugins'
$TempDir = $null

try {
  $LocalPlugins = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'plugins' } else { $null }
  if ($LocalPlugins -and (Test-Path $LocalPlugins -PathType Container)) {
    $SrcPlugins = $LocalPlugins
  } else {
    $TempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("agy-themes-" + [System.Guid]::NewGuid().ToString('N'))
    Write-Host 'Cloning antigravity-themes...'
    git clone --depth 1 --quiet $RepoUrl $TempDir
    if ($LASTEXITCODE -ne 0) { throw 'git clone failed' }
    $SrcPlugins = Join-Path $TempDir 'plugins'
  }

  $Available = @(Get-ChildItem -Path $SrcPlugins -Directory | Sort-Object Name | ForEach-Object { $_.Name })

  if ($List) {
    Write-Host 'Available themes:'
    foreach ($t in $Available) { Write-Host "  - $t" }
    return
  }

  $Targets = if ($Theme -and $Theme.Count -gt 0) { $Theme } else { $Available }
  New-Item -ItemType Directory -Force -Path $DestDir | Out-Null

  foreach ($name in $Targets) {
    $src = Join-Path $SrcPlugins $name
    if (-not (Test-Path $src -PathType Container)) {
      Write-Warning "Skipping unknown theme '$name'. Available: $($Available -join ', ')"
      continue
    }
    $dst = Join-Path $DestDir $name
    if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
    Copy-Item -Path $src -Destination $dst -Recurse -Force
    Write-Host "Installed: $name -> $dst"
  }

  if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "`nHint: Node.js >= 18 is recommended for the interactive control panel & auto-rotate."
  }

  Write-Host "`nDone! Next steps in Antigravity:"
  Write-Host "  1. Open Settings > Appearance > Preset (or Plugins -> <theme>) and click Apply."
  Write-Host "  2. If the control panel does not appear immediately, restart Antigravity once."
} finally {
  if ($TempDir -and (Test-Path $TempDir)) {
    Remove-Item $TempDir -Recurse -Force -ErrorAction SilentlyContinue
  }
}
