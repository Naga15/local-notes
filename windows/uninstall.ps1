# Removes the Local Notes program for the current user. Same as Settings > Apps > Local Notes > Uninstall.
# Your notes are kept.
$exe = Join-Path $env:LOCALAPPDATA 'Programs\Local Notes\Local-Notes.exe'
if (Test-Path $exe) { Start-Process -FilePath $exe -ArgumentList '--uninstall', '--quiet' -Wait }
Write-Output 'Local Notes removed. Your notes were kept.'
