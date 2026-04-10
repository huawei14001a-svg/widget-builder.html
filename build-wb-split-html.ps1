$base = "c:\Users\vosit\OneDrive\Documents\HTML"
$src = Join-Path $base "widget-builder.html"
$raw = [System.IO.File]::ReadAllText($src, [System.Text.Encoding]::UTF8)
$raw = [regex]::Replace($raw, '(?s)<style>.*?</style>', '<link rel="stylesheet" href="../CSS/widget-builder.css" />')
$raw = [regex]::Replace($raw, '(?s)<script>\s*\(function \(\) \{.*?\}\)\(\);\s*</script>', '<script src="../JavaScript/widget-builder.js"></script>')
$out = Join-Path $base "HTML\widget-builder.html"
[System.IO.File]::WriteAllText($out, $raw, [System.Text.UTF8Encoding]::new($false))
Copy-Item (Join-Path $base "widget-builder-vars.json") (Join-Path $base "HTML\widget-builder-vars.json") -Force
Write-Output "Wrote $out"
