# Universal fix for all remaining unprefixed /s/ paths across ALL html files

$dir = "c:\Users\ASUS\OneDrive\Desktop\skilizee\gammaJ"
$prefix = "https://login.skillizee.io"

$files = Get-ChildItem -Path $dir -Filter "*.html" -File

foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    if ([string]::IsNullOrWhiteSpace($content)) { continue }
    
    $changed = $false
    
    # 1. Fix img src="/s/..."
    if ($content -match 'src="/s/') {
        $content = $content -replace 'src="/s/', "src=`"$prefix/s/"
        $changed = $true
    }
    
    # 2. Fix CSS url('/s/...')
    if ($content -match "url\('/s/") {
        $content = $content -replace "url\('/s/", "url('$prefix/s/"
        $changed = $true
    }
    
    # 3. Fix JS string '/s/articles/...'
    if ($content -match "'/s/articles/") {
        $content = $content -replace "'/s/articles/", "'$prefix/s/articles/"
        $changed = $true
    }
    
    # 4. Fix data-dark-src="/s/..."
    if ($content -match 'data-dark-src="/s/') {
        $content = $content -replace 'data-dark-src="/s/', "data-dark-src=`"$prefix/s/"
        $changed = $true
    }
    
    if ($changed) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
        Write-Host "Fixed: $($file.Name)" -ForegroundColor Green
    } else {
        Write-Host "OK: $($file.Name)" -ForegroundColor DarkGray
    }
}

Write-Host "`nAll files checked!" -ForegroundColor Magenta
