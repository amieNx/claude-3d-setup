# Installs one group of skills on this computer. Checks every file against its checksum first.
#   powershell -ExecutionPolicy Bypass -File scripts\install_skills.ps1 -Category house
# Skills that are already installed are left alone unless you add -Force.
param([string]$Category = 'house', [string]$Target, [switch]$Force)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$file = Join-Path $root "skills\manifests\$Category.json"
if (-not (Test-Path $file)) { Write-Host "No group called '$Category'. Choose one of:"; Get-ChildItem "$root\skills\manifests" -Filter *.json | ForEach-Object { "  $($_.BaseName)" }; exit 1 }
$m = [IO.File]::ReadAllText($file) | ConvertFrom-Json
if (-not $Target) { if ($m.source -eq 'revit') { $Target = "$env:APPDATA\pyRevit\agent\skills" } else { $Target = "$env:USERPROFILE\.claude\skills" } }
$index = [IO.File]::ReadAllText("$root\skills\index.json") | ConvertFrom-Json
$sets = @($m.skills | ForEach-Object { $_.files }); if ($m.source -eq 'blender') { $sets += $index.shared }
foreach ($s in $sets) { foreach ($p in $s.PSObject.Properties) { if ((Get-FileHash -LiteralPath (Join-Path $root $p.Name) -Algorithm SHA256).Hash -ne $p.Value) { Write-Host "STOPPED. This file was changed: $($p.Name)"; exit 1 } } }
New-Item -ItemType Directory -Force $Target | Out-Null
$names = @($m.skills | ForEach-Object { $_.name }); if ($m.source -eq 'blender') { $names += 'references' }
$new = 0; $kept = 0
foreach ($n in $names) {
  $to = Join-Path $Target $n
  if ((Test-Path $to) -and -not $Force) { $kept++; continue }
  New-Item -ItemType Directory -Force $to | Out-Null
  Copy-Item (Join-Path $root "skills\$($m.source)\$n\*") $to -Recurse -Force; $new++
}
Write-Host "Group '$Category': $new folders installed, $kept already there. Place: $Target"
if ($m.source -eq 'revit') { Write-Host "Now turn on user skills in the pyRevit agent settings, then restart Revit." } else { Write-Host "Now restart Claude." }
