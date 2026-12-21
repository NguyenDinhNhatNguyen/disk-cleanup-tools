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
'{0}: {1:N2} GB' -f $(if ($Apply) { 'Deleted' } else { 'Would delete' }), ($total / 1GB)
