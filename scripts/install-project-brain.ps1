param(
  [string]$SourceDir = $(Join-Path (Split-Path -Parent $PSScriptRoot) 'project-brain')
)

$targets = @(
  (Join-Path $env:USERPROFILE '.claude\skills\project-brain'),
  (Join-Path $env:USERPROFILE '.codex\skills\project-brain')
)

foreach ($target in $targets) {
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  Copy-Item -Recurse -Force "$SourceDir\*" $target
  Write-Host "Installed to $target"
}

Write-Host "Done. Verify with:"
Write-Host "  Get-ChildItem -Recurse $env:USERPROFILE\.claude\skills\project-brain"
Write-Host "  Get-ChildItem -Recurse $env:USERPROFILE\.codex\skills\project-brain"
