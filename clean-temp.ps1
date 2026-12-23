# Dry run by default; pass -Apply to delete.
param([switch]$Apply)
$temp = Join-Path $env:LOCALAPPDATA 'Temp'
$cut = (Get-Date).AddDays(-3)
$total = 0
foreach ($e in Get-ChildItem -LiteralPath $temp -Force) {
    # Skip links, and Claude scratch data that may hold unsaved work.
    if ($e.Name -eq 'claude' -or ($e.Attributes -band [IO.FileAttributes]::ReparsePoint)) { continue }
    $err = $null
    $all = @($e) + @(if ($e.PSIsContainer) { Get-ChildItem -LiteralPath $e.FullName -Recurse -Force -ErrorAction SilentlyContinue -ErrorVariable err })
    if ($err -or ($all | Where-Object { $_.LastWriteTime -gt $cut -or $_.CreationTime -gt $cut })) { continue }
    $size = ($all | Where-Object { -not $_.PSIsContainer } | Measure-Object Length -Sum).Sum
    '{0,8:N1} MB  {1}' -f ($size / 1MB), $e.Name
    if ($Apply) {
        try {
            if ($e.PSIsContainer) { [IO.Directory]::Delete($e.FullName, $true) } else { [IO.File]::Delete($e.FullName) }
        } catch { Write-Warning "$($e.Name): $($_.Exception.Message)"; continue }
    }
    $total += $size
}
# Chrome rebuilds these caches; skip them while Chrome runs so no file is in use.
$chrome = Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data'
if (Get-Process chrome -ErrorAction SilentlyContinue) { 'Chrome is running, its cache was skipped. Close Chrome and run again.' }
elseif (Test-Path -LiteralPath $chrome) {
    foreach ($p in Get-ChildItem -LiteralPath $chrome -Directory | Where-Object { $_.Name -eq 'Default' -or $_.Name -like 'Profile *' }) {
        foreach ($s in 'Cache', 'Code Cache', 'GPUCache') {
            $d = Get-Item -LiteralPath (Join-Path $p.FullName $s) -Force -ErrorAction SilentlyContinue
            if (-not $d -or ($d.Attributes -band [IO.FileAttributes]::ReparsePoint)) { continue }
            $size = (Get-ChildItem -LiteralPath $d.FullName -Recurse -File -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum
            '{0,8:N1} MB  Chrome {1}\{2}' -f ($size / 1MB), $p.Name, $s
            if ($Apply) {
                try { [IO.Directory]::Delete($d.FullName, $true) }
                catch { Write-Warning "Chrome $($p.Name)\${s}: $($_.Exception.Message)"; continue }
            }
            $total += $size
        }
    }
}
'{0}: {1:N2} GB' -f $(if ($Apply) { 'Deleted' } else { 'Would delete' }), ($total / 1GB)
