# Fix 1.3.html - prefix images, CSS urls, append responsive+zoom

$file = "c:\Users\ASUS\OneDrive\Desktop\skilizee\gammaJ\1.3.html"
$prefix = "https://login.skillizee.io"

$content = Get-Content -Path $file -Raw -Encoding UTF8

# 1. Prefix img src="/s/..."
$content = $content -replace 'src="/s/', "src=`"$prefix/s/"

# 2. Prefix CSS url('/s/...')
$content = $content -replace "url\('/s/", "url('$prefix/s/"

# 3. Prefix topicImages JS object paths
$content = $content -replace "'/s/articles/", "'$prefix/s/articles/"

# 4. Check if responsive CSS already injected (avoid duplication)
if ($content -notmatch 'GLOBAL RESPONSIVE & ZOOM FIXES') {

$responsiveCSS = @'

<style type="text/css">
/* ===== GLOBAL RESPONSIVE & ZOOM FIXES ===== */
img {
    max-width: 100%;
    height: auto;
    object-fit: contain;
}
.topic-content img {
    max-width: 100%;
    height: auto;
    object-fit: contain;
    cursor: zoom-in;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    border-radius: 12px;
}
.topic-content img:hover {
    transform: scale(1.02);
    box-shadow: 0 6px 24px rgba(37,99,235,0.25);
}
iframe {
    max-width: 100%;
    height: auto;
    min-height: 280px;
}
.youtube-wrapper,
.youtube-embed-wrapper {
    position: relative;
    width: 100%;
    padding-bottom: 56.25%;
    height: 0;
    overflow: hidden;
    border-radius: 12px;
    margin: 12px auto;
}
.youtube-wrapper iframe,
.youtube-embed-wrapper iframe {
    position: absolute;
    top: 0; left: 0;
    width: 100%;
    height: 100%;
    border: none;
    border-radius: 12px;
}
.table-responsive-wrapper {
    width: 100%;
    overflow-x: auto;
    -webkit-overflow-scrolling: touch;
    margin: 12px 0;
    border-radius: 10px;
}
.iframe-container {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    width: 100%;
}
.iframe-container > div {
    flex: 1 1 300px;
    min-width: 0;
}
.iframe-container iframe {
    width: 100%;
    min-height: 300px;
    aspect-ratio: 16/9;
}
.activity-container,
.quiz,
.key-takeaways {
    max-width: 100%;
    box-sizing: border-box;
}
.image-tab {
    max-width: 100%;
    box-sizing: border-box;
}
.image-tab img {
    max-width: 100%;
    height: auto;
    cursor: zoom-in;
}
.audio-container {
    max-width: 100%;
    box-sizing: border-box;
}
.img-zoom-overlay {
    position: fixed;
    top: 0; left: 0;
    width: 100vw;
    height: 100vh;
    background: rgba(0,0,0,0.88);
    backdrop-filter: blur(8px);
    -webkit-backdrop-filter: blur(8px);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 2147483647;
    opacity: 0;
    visibility: hidden;
    transition: opacity 0.3s ease, visibility 0.3s ease;
    cursor: zoom-out;
    padding: 20px;
    box-sizing: border-box;
}
.img-zoom-overlay.active {
    opacity: 1;
    visibility: visible;
}
.img-zoom-overlay img {
    max-width: 95vw;
    max-height: 90vh;
    object-fit: contain;
    border-radius: 12px;
    box-shadow: 0 20px 60px rgba(0,0,0,0.5);
    transform: scale(0.92);
    transition: transform 0.35s cubic-bezier(0.22,1,0.36,1);
    cursor: zoom-out;
}
.img-zoom-overlay.active img {
    transform: scale(1);
}
.img-zoom-close {
    position: absolute;
    top: 20px;
    right: 28px;
    width: 44px;
    height: 44px;
    background: rgba(255,255,255,0.15);
    border: 2px solid rgba(255,255,255,0.4);
    border-radius: 50%;
    color: white;
    font-size: 24px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.25s ease;
    backdrop-filter: blur(4px);
    z-index: 2147483647;
}
.img-zoom-close:hover {
    background: rgba(255,255,255,0.3);
    transform: scale(1.1) rotate(90deg);
}
@media (max-width: 768px) {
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
    header h1, header h3 {
        font-size: clamp(1.4em, 5vw, 1.8em) !important;
        word-wrap: break-word;
        overflow-wrap: break-word;
    }
    header h2 {
        font-size: clamp(1.2em, 4.5vw, 1.5em) !important;
        word-wrap: break-word;
    }
    main {
        padding: 10px !important;
        width: 100% !important;
        display: flex !important;
        flex-direction: column !important;
        align-items: center !important;
        box-sizing: border-box !important;
    }
    .topic {
        width: 95% !important;
        max-width: 95% !important;
        padding: 14px !important;
        margin: 10px auto !important;
        border-radius: 12px !important;
        box-sizing: border-box !important;
    }
    .topic:hover {
        transform: none !important;
    }
    .topic-heading {
        padding: 8px !important;
    }
    .topic-heading:hover {
        transform: none !important;
    }
    .topic-heading h2 {
        font-size: clamp(1.1em, 4.5vw, 1.4em) !important;
        word-wrap: break-word;
    }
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
    .topic-content p,
    .topic-content li,
    .step-text {
        font-size: clamp(14px, 3.8vw, 17px) !important;
        max-width: 100% !important;
        word-wrap: break-word;
        overflow-wrap: break-word;
    }
    .topic-content img {
        max-width: 100% !important;
        max-height: none !important;
        width: 100% !important;
        height: auto !important;
        border-radius: 8px !important;
        margin: 8px 0 !important;
    }
    .topic-content h3 {
        font-size: clamp(1em, 4vw, 1.2em) !important;
        max-width: 100% !important;
        padding: 8px 12px !important;
    }
    iframe:not(.youtube):not(.youtube-embed) {
        width: 100% !important;
        height: 50vw !important;
        min-height: 220px !important;
        max-height: 400px !important;
    }
    .iframe-container {
        flex-direction: column !important;
    }
    .iframe-container iframe {
        min-height: 220px !important;
    }
    .youtube-wrapper {
        max-width: 100% !important;
    }
    .image-tab {
        max-width: 100% !important;
        flex: 1 1 100% !important;
    }
    .image-tab img {
        max-width: 100% !important;
    }
    table {
        display: block;
        overflow-x: auto;
        -webkit-overflow-scrolling: touch;
        font-size: clamp(13px, 3.2vw, 15px) !important;
    }
    th, td {
        padding: 8px !important;
        font-size: clamp(13px, 3.2vw, 15px) !important;
        white-space: nowrap;
    }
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
    .sidebar {
        z-index: 9999 !important;
    }
    #back-to-top {
        bottom: 75px !important;
        right: 12px !important;
        width: 40px !important;
        height: 40px !important;
        font-size: 20px !important;
    }
    #gustoraFullscreenBtn {
        width: 48px !important;
        height: 48px !important;
        top: 12px !important;
        right: 12px !important;
    }
    #gustoraFullscreenBtn svg {
        width: 26px !important;
        height: 26px !important;
    }
    #notesBtn {
        width: 50px !important;
        height: 50px !important;
        bottom: 75px !important;
        left: 12px !important;
    }
    #notesBtn img {
        width: 26px !important;
        height: 26px !important;
    }
    #notesPanel {
        bottom: 135px !important;
        left: 8px !important;
        width: calc(100vw - 16px) !important;
        max-width: 100% !important;
    }
    .audio-container {
        width: 100% !important;
        aspect-ratio: 16/9;
    }
    .quiz-question {
        grid-template-columns: 1fr !important;
    }
    .timeline-wrapper {
        padding: 12px !important;
        width: 95% !important;
        margin-left: auto !important;
        margin-right: auto !important;
        box-sizing: border-box !important;
    }
    .timeline-container {
        padding: 20px 10px 40px 50px !important;
    }
    .timeline-line {
        left: 20px !important;
    }
    .timeline-item {
        width: 100% !important;
        left: 0 !important;
        margin: 30px 0 !important;
    }
    .timeline-item .timeline-dot {
        left: -40px !important;
        right: auto !important;
    }
    .timeline-card {
        padding: 14px !important;
    }
    .timeline-card::before {
        display: none !important;
    }
    .timeline-card h2 {
        font-size: 1.2rem !important;
    }
    .subtopic {
        font-size: 0.85rem !important;
    }
    #video-player {
        max-width: 100% !important;
        padding: 0 !important;
    }
    #video-player iframe {
        width: 100% !important;
        aspect-ratio: 16/9;
    }
    .theme-table {
        max-width: 100% !important;
    }
    .key-takeaways {
        padding: 12px !important;
    }
    .scroll-toggle {
        width: 100% !important;
        font-size: clamp(14px, 3.5vw, 16px) !important;
        padding: 10px 16px !important;
    }
    .activity-container {
        max-width: 100% !important;
    }
    .feature-cards {
        grid-template-columns: 1fr !important;
    }
    .emoji-bg {
        display: none !important;
    }
}
@media (max-width: 480px) {
    header h1, header h3 {
        font-size: clamp(1.2em, 5vw, 1.5em) !important;
    }
    header h2 {
        font-size: clamp(1em, 4vw, 1.3em) !important;
    }
    .topic-heading h2 {
        font-size: clamp(1em, 4vw, 1.2em) !important;
    }
    th, td {
        padding: 6px 4px !important;
        font-size: clamp(12px, 3vw, 14px) !important;
    }
}
</style>
<div class="img-zoom-overlay" id="imgZoomOverlay">
    <button class="img-zoom-close" id="imgZoomClose">&times;</button>
    <img id="imgZoomImage" src="" alt="Zoomed image" />
</div>
<script>
(function(){
    var overlay = document.getElementById('imgZoomOverlay');
    var zoomImg = document.getElementById('imgZoomImage');
    var closeBtn = document.getElementById('imgZoomClose');
    function attachZoom() {
        var imgs = document.querySelectorAll('.topic-content img, .image-tab img, .theme-table');
        imgs.forEach(function(img) {
            if (img.dataset.zoomBound) return;
            img.dataset.zoomBound = 'true';
            img.style.cursor = 'zoom-in';
            img.addEventListener('click', function(e) {
                e.stopPropagation();
                zoomImg.src = this.src;
                overlay.classList.add('active');
                document.body.style.overflow = 'hidden';
            });
        });
    }
    function closeZoom() {
        overlay.classList.remove('active');
        document.body.style.overflow = '';
        setTimeout(function(){ zoomImg.src = ''; }, 300);
    }
    overlay.addEventListener('click', closeZoom);
    closeBtn.addEventListener('click', function(e) {
        e.stopPropagation();
        closeZoom();
    });
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') closeZoom();
    });
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', attachZoom);
    } else {
        attachZoom();
    }
    setTimeout(attachZoom, 1000);
    setTimeout(attachZoom, 3000);
})();
</script>
'@

$content = $content + "`r`n" + $responsiveCSS

}

Set-Content -Path $file -Value $content -Encoding UTF8 -NoNewline
Write-Host "1.3.html fixed!" -ForegroundColor Green
