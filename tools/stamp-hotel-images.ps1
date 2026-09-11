$hi = (Get-FileHash "js\hotel-images.js" -Algorithm SHA256).Hash.Substring(0,10).ToLowerInvariant()
Write-Output "hotel-images=$hi"
function Write-WithRetry($path, $content) {
  for ($i = 1; $i -le 6; $i++) {
    try { [System.IO.File]::WriteAllText($path, $content); return $true } catch { Start-Sleep -Milliseconds (100 * $i) }
  }
  return $false
}
Get-ChildItem -Filter "*.html" | Where-Object { $_.Name -ne "coming.html" } | ForEach-Object {
  $raw = [System.IO.File]::ReadAllText($_.FullName)
  $u = [regex]::Replace($raw, '/js/hotel-images\.js\?v=[a-f0-9]+', "/js/hotel-images.js?v=$hi")
  if ($u -eq $raw) { return }
  if (Write-WithRetry $_.FullName $u) { Write-Output ("stamped " + $_.Name) } else { Write-Output ("FAILED " + $_.Name) }
}
