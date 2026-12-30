# Checks this computer against the versions in this repository. It only reads; it changes nothing.
#   powershell -ExecutionPolicy Bypass -File scripts\check_setup.ps1
param([string]$Python)
$root = Split-Path $PSScriptRoot; $bad = 0
function Show-Result($ok, $what, $detail) { if ($ok) { $t = 'OK   ' } else { $t = 'CHECK'; $script:bad++ }; Write-Host "$t  $what  $detail" }
$want = [ordered]@{ 'Autodesk Revit 2027' = '27.4.0.31'; 'Autodesk AutoCAD 2027 - English' = '26.0.156.0'; 'pyRevit version *' = '7.0.1.26312'; 'Blender' = '5.3.1' }
$apps = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue
foreach ($k in $want.Keys) { $v = @($apps | Where-Object { $_.DisplayName -like $k } | ForEach-Object { $_.DisplayVersion } | Select-Object -Unique); Show-Result ($v -contains $want[$k]) $k.Replace(' version *', '') "wanted $($want[$k]), found $(if ($v) { $v -join ', ' } else { 'nothing' })" }
if (-not $Python) { $Python = "$env:LOCALAPPDATA\Programs\Python\Python315\python.exe" }
if (Test-Path $Python) {
  $have = @{}; & $Python -m pip list --format=freeze --disable-pip-version-check | ForEach-Object { $a = $_ -split '=='; $have[($a[0].ToLower() -replace '[-_.]+', '-')] = $a[1] }
  $diff = @(); $n = 0
  foreach ($l in Get-Content "$root\connectors\autocad\requirements.txt") { if ($l -match '^([^#=\s]+)==(\S+)') { $n++; $h = $have[($Matches[1].ToLower() -replace '[-_.]+', '-')]; if ($h -ne $Matches[2]) { $diff += "$($Matches[1]) wanted $($Matches[2]) found $h" } } }
  Show-Result ($diff.Count -eq 0) 'AutoCAD connector packages' "$($n - $diff.Count) of $n correct $($diff -join '; ')"
  $out = & $Python "$root\scripts\build_manifests.py" --check; Show-Result ($LASTEXITCODE -eq 0) 'Skills and knowledge base' $out
} else { Show-Result $false 'Python 3.15' "not found at $Python" }
foreach ($p in 'acad', 'Revit', 'blender') { if (Get-Process $p -ErrorAction SilentlyContinue) { $s = 'open' } else { $s = 'closed (open it before Claude uses it)' }; Write-Host "INFO   $p is $s" }
$c = New-Object Net.Sockets.TcpClient; try { $c.Connect('localhost', 9876); $s = 'answers on port 9876' } catch { $s = 'does not answer on port 9876; open Blender and start the MCP add-on' } finally { $c.Close() }; Write-Host "INFO   Blender connection $s"
if ($bad) { Write-Host "`n$bad item(s) to check. See docs\runbook.md."; exit 1 } else { Write-Host "`nEverything matches."; exit 0 }
