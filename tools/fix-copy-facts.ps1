$files = @(
  "index.html",
  "about.html",
  "rooms.html",
  "facilities.html",
  "room-details.html",
  "terms.html",
  "coming.html",
  "js\hotel-images.js"
)
foreach ($f in $files) {
  if (!(Test-Path $f)) { Write-Output "missing $f"; continue }
  $path = (Resolve-Path $f).Path
  $c = [System.IO.File]::ReadAllText($path)
  $n = $c
  $n = $n.Replace("106 rooms", "91 rooms")
  $n = $n.Replace("About 15 minutes from", "About 10 to 15 minutes from")
  $n = $n.Replace("about 15 minutes from", "about 10 to 15 minutes from")
  $n = $n.Replace("check-out is by 11:00", "check-out is by 12:00")
  $n = $n.Replace("check-out by 11:00", "check-out by 12:00")
  $n = $n.Replace("Check-out 11:00", "Check-out 12:00")
  $n = $n.Replace("prior to 11:00 local time", "prior to 12:00 local time")
  if ($n -ne $c) {
    [System.IO.File]::WriteAllText($path, $n)
    Write-Output "updated $f"
  } else {
    Write-Output "unchanged $f"
  }
}
