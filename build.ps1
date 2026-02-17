# Build script to inline CSS and JS into moviehd4u.html
$css = ""
$css += Get-Content 'c:/Users/hp/m/css/styles.css' -Raw
$css += "`n"
$css += Get-Content 'c:/Users/hp/m/css/home.css' -Raw
$css += "`n"
$css += Get-Content 'c:/Users/hp/m/css/movie.css' -Raw
$css += "`n"
$css += Get-Content 'c:/Users/hp/m/css/admin.css' -Raw

$dataJS = Get-Content 'c:/Users/hp/m/js/data.js' -Raw

$html = Get-Content 'c:/Users/hp/m/moviehd4u.html' -Raw

# Replace CSS links with inline style block
$cssLinks = '<link rel="stylesheet" href="css/styles.css">\s*<link rel="stylesheet" href="css/home.css">\s*<link rel="stylesheet" href="css/movie.css">\s*<link rel="stylesheet" href="css/admin.css">'
$cssBlock = "<style>`n$css`n    </style>"
$html = [regex]::Replace($html, $cssLinks, $cssBlock)

# Replace data.js script tag with inline content
$jsTag = '<script src="js/data.js"></script>'
$jsBlock = "<script>`n$dataJS`n    </script>"
$html = $html.Replace($jsTag, $jsBlock)

$html | Set-Content 'c:/Users/hp/m/moviehd4u.html' -Encoding UTF8

Write-Output "Done! File size:"
(Get-Item 'c:/Users/hp/m/moviehd4u.html').Length
