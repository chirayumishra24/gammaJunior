# Fix centering on mobile across all HTML files

$dir = "c:\Users\ASUS\OneDrive\Desktop\skilizee\gammaJ"

$oldCSS = @'
    body {
        padding-right: 0 !important;
        font-size: clamp(15px, 3.8vw, 18px) !important;
        max-width: 100% !important;
    }
    header {
        width: 100% !important;
        border-radius: 0 !important;
        padding: 16px 10px !important;
    }
'@

$newCSS = @'
    body {
        padding: 0 !important;
        padding-right: 0 !important;
        font-size: clamp(15px, 3.8vw, 18px) !important;
        max-width: 100% !important;
        margin: 0 auto !important;
        display: flex !important;
        flex-direction: column !important;
        align-items: center !important;
        width: 100% !important;
        box-sizing: border-box !important;
    }
    header {
        width: 95% !important;
        max-width: 95% !important;
        border-radius: 0 !important;
        padding: 16px 10px !important;
        margin: 0 auto !important;
        box-sizing: border-box !important;
    }
'@

$oldMain = @'
    main {
        padding: 10px !important;
    }
'@

$newMain = @'
    main {
        padding: 10px !important;
        width: 100% !important;
        display: flex !important;
        flex-direction: column !important;
        align-items: center !important;
        box-sizing: border-box !important;
    }
'@

$oldTopic = @'
    .topic {
        width: 100% !important;
        max-width: 100% !important;
        padding: 14px !important;
        margin: 10px 0 !important;
        border-radius: 12px !important;
        box-sizing: border-box;
    }
'@

$newTopic = @'
    .topic {
        width: 95% !important;
        max-width: 95% !important;
        padding: 14px !important;
        margin: 10px auto !important;
        border-radius: 12px !important;
        box-sizing: border-box !important;
    }
'@

$oldFooter = @'
    footer {
        width: 100% !important;
        max-width: 100% !important;
        border-radius: 12px 12px 0 0 !important;
        font-size: clamp(13px, 3.5vw, 16px) !important;
        padding: 12px !important;
    }
'@

$newFooter = @'
    footer {
        width: 95% !important;
        max-width: 95% !important;
        border-radius: 12px 12px 0 0 !important;
        font-size: clamp(13px, 3.5vw, 16px) !important;
        padding: 12px !important;
        margin-left: auto !important;
        margin-right: auto !important;
        box-sizing: border-box !important;
    }
'@

$oldTopicContent = @'
    .topic-content {
        padding: 0 !important;
    }
'@

$newTopicContent = @'
    .topic-content {
        padding: 0 !important;
        width: 100% !important;
        display: flex !important;
        flex-direction: column !important;
        align-items: center !important;
        box-sizing: border-box !important;
    }
    .topic-content > * {
        max-width: 100% !important;
        box-sizing: border-box !important;
    }
'@

# Also fix the timeline wrapper
$oldTimeline = @'
    .timeline-wrapper {
        padding: 12px !important;
        width: 100% !important;
    }
'@

$newTimeline = @'
    .timeline-wrapper {
        padding: 12px !important;
        width: 95% !important;
        margin-left: auto !important;
        margin-right: auto !important;
        box-sizing: border-box !important;
    }
'@

$files = Get-ChildItem -Path $dir -Filter "*.html" -File

foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    
    if ([string]::IsNullOrWhiteSpace($content)) { continue }
    
    $content = $content.Replace($oldCSS, $newCSS)
    $content = $content.Replace($oldMain, $newMain)
    $content = $content.Replace($oldTopic, $newTopic)
    $content = $content.Replace($oldFooter, $newFooter)
    $content = $content.Replace($oldTopicContent, $newTopicContent)
    $content = $content.Replace($oldTimeline, $newTimeline)
    
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
    Write-Host "Fixed: $($file.Name)" -ForegroundColor Green
}

Write-Host "`nCentering fixed!" -ForegroundColor Magenta
