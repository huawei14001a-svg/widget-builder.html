$base = "c:\Users\vosit\OneDrive\Documents\HTML"
$src = Join-Path $base "widget-builder.html"
$lines = [System.IO.File]::ReadAllLines($src, [System.Text.Encoding]::UTF8)
# CSS: lines index 8 through 1381 (1-based 9-1382), strip 4 leading spaces
$cssLines = for ($i = 8; $i -le 1381; $i++) {
  $line = $lines[$i]
  if ($line.Length -ge 4 -and $line.Substring(0,4) -eq "    ") { $line.Substring(4) } else { $line }
}
[System.IO.File]::WriteAllLines((Join-Path $base "CSS\widget-builder.css"), $cssLines, [System.Text.UTF8Encoding]::new($false))
# JS: from line containing "(function () {" to line with "})();"
$jsStart = -1
$jsEnd = -1
for ($i = 0; $i -lt $lines.Length; $i++) {
  if ($lines[$i] -match '^\(function \(\) \{') { $jsStart = $i; break }
}
for ($i = $lines.Length - 1; $i -ge 0; $i--) {
  if ($lines[$i] -match '^\}\)\(\);') { $jsEnd = $i; break }
}
if ($jsStart -lt 0 -or $jsEnd -lt 0) { throw "JS bounds not found" }
$jsBlock = $lines[$jsStart..$jsEnd] -join "`n"
[System.IO.File]::WriteAllText((Join-Path $base "JavaScript\widget-builder.js"), $jsBlock, [System.Text.UTF8Encoding]::new($false))
Write-Output "OK css lines $($cssLines.Count) js $($jsEnd-$jsStart+1)"
