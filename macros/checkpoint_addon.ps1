# Addon checkpoint: copies projects/tc_bonder_v2 -> projects/tc_bonder_v2_backup/snap_addon_A or snap_addon_B (alternating).
# Writes only inside those two folders (+ last_snap_addon.txt); never deletes anything.
$root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)   # ...\projects
$src  = Join-Path $root "tc_bonder_v2"
$bak  = Join-Path $root "tc_bonder_v2_backup"
$mark = Join-Path $bak "last_snap_addon.txt"
$last = if (Test-Path $mark) { (Get-Content $mark -Raw).Trim() } else { "snap_addon_B" }
$next = if ($last -eq "snap_addon_A") { "snap_addon_B" } else { "snap_addon_A" }
$dst  = Join-Path $bak $next
New-Item -ItemType Directory -Force $dst | Out-Null
Copy-Item -Path (Join-Path $src "*") -Destination $dst -Recurse -Force
Set-Content -Path $mark -Value $next -Encoding ascii
$n = (Get-ChildItem $src -Recurse -File).Count
$m = (Get-ChildItem $dst -Recurse -File).Count
Write-Output "$next $(Get-Date -Format 'yyyy-MM-dd HH:mm') src=$n dst=$m"
