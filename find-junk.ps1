# Lists junk candidates; only the rows you select go to the Recycle Bin.
Add-Type -AssemblyName Microsoft.VisualBasic
$dirs = @("$env:USERPROFILE\Downloads") + ('Desktop','MyDocuments','MyVideos','MyPictures','MyMusic' | ForEach-Object { [Environment]::GetFolderPath($_) }) |
    Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -Unique
# Skip Git internals and cloud-only files (0x401000), which hashing would download.
$files = $dirs | ForEach-Object { Get-ChildItem -LiteralPath $_ -Recurse -File -Force -ErrorAction SilentlyContinue } |
    Where-Object { $_.FullName -notmatch '\\\.git\\' -and -not ([int]$_.Attributes -band 0x401000) } | Sort-Object FullName -Unique
function New-Row($reason, $file) { [pscustomobject]@{ Reason = $reason; MB = [math]::Round($file.Length / 1MB, 1); Modified = $file.LastWriteTime; Path = $file.FullName } }
$docs = '.pdf','.docx','.xlsx','.pptx','.zip','.rar','.7z','.jpg','.png','.mp4','.mp3','.exe','.msi'
$rows = @(
    $files | Where-Object Length -ge 300MB | ForEach-Object { New-Row 'Large' $_ }
    $files | Where-Object { $_.Extension -in '.crdownload','.part','.partial','.dmp' } | ForEach-Object { New-Row 'Partial download or dump' $_ }
    $files | Where-Object { $_.Length -eq 0 -and $_.Extension -in $docs } | ForEach-Object { New-Row 'Empty file' $_ }
    # The first copy of each duplicate is never listed as a duplicate.
    $files | Where-Object Length -ge 50MB | Group-Object Length | Where-Object Count -gt 1 | ForEach-Object { $_.Group } |
        Get-FileHash -ErrorAction SilentlyContinue | Group-Object Hash | Where-Object Count -gt 1 |
        ForEach-Object { $keep = $_.Group[0].Path; $_.Group | Select-Object -Skip 1 | ForEach-Object { New-Row "Duplicate of $keep" (Get-Item -LiteralPath $_.Path -Force) } }
    $sh = New-Object -ComObject WScript.Shell
    Get-ChildItem ([Environment]::GetFolderPath('Desktop')) -Filter *.lnk | ForEach-Object {
        $t = $sh.CreateShortcut($_.FullName).TargetPath
        if ($t -match '^[A-Z]:\\' -and (Test-Path $t.Substring(0, 3)) -and -not (Test-Path -LiteralPath $t)) { New-Row 'Broken shortcut' $_ }
    }
)
$pick = $rows | Out-GridView -Title 'Select files to move to the Recycle Bin' -PassThru
foreach ($path in $pick.Path | Select-Object -Unique) {
    try { [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile($path, 'AllDialogs', 'SendToRecycleBin') }
    catch { Write-Warning "${path}: $($_.Exception.Message)" }
}
