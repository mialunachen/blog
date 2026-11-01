<#
  Export the portfolio as a PDF (one slide per page) and a PowerPoint deck.

  Run from this folder (in PowerShell or Command Prompt):
    .\export-portfolio

  Output goes to exports\ :
    Mia-Luna-Chen-Portfolio.pdf    text stays selectable, links work, videos become thumbnails that link to YouTube
    Mia-Luna-Chen-Portfolio.pptx   16:9 deck with one full-slide picture per PDF page (needs PowerPoint installed)

  Drafts are included, so this works while the portfolio is still hidden from the live site.
  Add -PdfOnly to skip the PowerPoint file.
#>
param(
    [string]$Name = 'Mia-Luna-Chen-Portfolio',
    [switch]$PdfOnly
)

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") |
    Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $edge) { throw 'Microsoft Edge was not found (it is used to print the slides).' }

$outDir = Join-Path $PSScriptRoot 'exports'
$slideDir = Join-Path $outDir 'slides'
New-Item -ItemType Directory -Force $outDir, $slideDir | Out-Null
$pdf = Join-Path $outDir "$Name.pdf"
$port = 1414
$url = "http://127.0.0.1:$port/portfolio/"

Write-Host 'Starting a temporary preview server...' -ForegroundColor Cyan
$server = Start-Process -FilePath 'hugo' -PassThru -WindowStyle Hidden -ArgumentList @(
    'server', '--buildDrafts', '--renderToMemory', '--disableLiveReload', '--port', $port, '--bind', '127.0.0.1')
try {
    $ready = $false
    for ($i = 0; $i -lt 60 -and -not $ready; $i++) {
        try { $null = Invoke-WebRequest $url -UseBasicParsing -TimeoutSec 2; $ready = $true } catch { Start-Sleep -Seconds 1 }
    }
    if (-not $ready) { throw "The preview server didn't start." }

    Write-Host 'Saving PDF...' -ForegroundColor Cyan
    # A fresh Edge profile each run, so this never attaches to (or waits on) another Edge window.
    $profileDir = Join-Path $env:TEMP ('portfolio-export-' + [guid]::NewGuid())
    # Slide-sized window, so the page's text-fitting script runs at the same layout the PDF prints
    $edgeArgs = @('--headless=new', '--disable-gpu', '--window-size=1280,720', "--user-data-dir=`"$profileDir`"", '--no-pdf-header-footer',
        '--virtual-time-budget=15000', "--print-to-pdf=`"$pdf`"", $url)
    $p = Start-Process -FilePath $edge -ArgumentList $edgeArgs -PassThru -WindowStyle Hidden
    if (-not $p.WaitForExit(120000)) {
        Get-CimInstance Win32_Process -Filter "Name='msedge.exe'" | Where-Object { $_.CommandLine -like "*$profileDir*" } |
            ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
        throw 'Edge took too long to print the PDF.'
    }
    Start-Sleep -Seconds 1
    Remove-Item $profileDir -Recurse -Force -ErrorAction SilentlyContinue
} finally {
    Stop-Process -Id $server.Id -ErrorAction SilentlyContinue
}

if (-not $PdfOnly) {
    Write-Host 'Rendering slide images...' -ForegroundColor Cyan
    # Windows' built-in PDF renderer turns each page into a 1920x1080 PNG.
    Add-Type -AssemblyName System.Runtime.WindowsRuntime
    $null = [Windows.Storage.StorageFile, Windows.Storage, ContentType = WindowsRuntime]
    $null = [Windows.Storage.StorageFolder, Windows.Storage, ContentType = WindowsRuntime]
    $null = [Windows.Data.Pdf.PdfDocument, Windows.Data.Pdf, ContentType = WindowsRuntime]
    $null = [Windows.Data.Pdf.PdfPageRenderOptions, Windows.Data.Pdf, ContentType = WindowsRuntime]
    $null = [Windows.Graphics.Imaging.BitmapEncoder, Windows.Graphics.Imaging, ContentType = WindowsRuntime]
    $methods = [System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 }
    $asTaskOp = $methods | Where-Object { $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' } | Select-Object -First 1
    $asTaskAct = $methods | Where-Object { $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncAction' } | Select-Object -First 1
    function Wait-Op($op, [Type]$type) { $t = $asTaskOp.MakeGenericMethod($type).Invoke($null, @($op)); $null = $t.Wait(-1); $t.Result }
    function Wait-Action($act) { $null = $asTaskAct.Invoke($null, @($act)).Wait(-1) }

    Remove-Item (Join-Path $slideDir '*.png') -ErrorAction SilentlyContinue
    $file = Wait-Op ([Windows.Storage.StorageFile]::GetFileFromPathAsync($pdf)) ([Windows.Storage.StorageFile])
    $doc = Wait-Op ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($file)) ([Windows.Data.Pdf.PdfDocument])
    $folder = Wait-Op ([Windows.Storage.StorageFolder]::GetFolderFromPathAsync($slideDir)) ([Windows.Storage.StorageFolder])
    for ($i = 0; $i -lt $doc.PageCount; $i++) {
        $page = $doc.GetPage($i)
        $png = Wait-Op ($folder.CreateFileAsync(('slide-{0:D2}.png' -f ($i + 1)), [Windows.Storage.CreationCollisionOption]::ReplaceExisting)) ([Windows.Storage.StorageFile])
        $stream = Wait-Op ($png.OpenAsync([Windows.Storage.FileAccessMode]::ReadWrite)) ([Windows.Storage.Streams.IRandomAccessStream])
        $opts = New-Object Windows.Data.Pdf.PdfPageRenderOptions
        $opts.DestinationWidth = 1920
        $opts.DestinationHeight = 1080
        $opts.BitmapEncoderId = [Windows.Graphics.Imaging.BitmapEncoder]::PngEncoderId
        Wait-Action ($page.RenderToStreamAsync($stream, $opts))
        $stream.Dispose()
        $page.Dispose()
    }

    # Windows scales the render size by the display's zoom level, so normalize every image to exactly 1920x1080.
    Add-Type -AssemblyName System.Drawing
    foreach ($image in Get-ChildItem $slideDir -Filter 'slide-*.png') {
        $bytes = [IO.File]::ReadAllBytes($image.FullName)
        $source = [Drawing.Image]::FromStream((New-Object IO.MemoryStream (, $bytes)))
        if ($source.Width -ne 1920) {
            $target = New-Object Drawing.Bitmap 1920, 1080
            $g = [Drawing.Graphics]::FromImage($target)
            $g.InterpolationMode = [Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $g.DrawImage($source, 0, 0, 1920, 1080)
            $g.Dispose()
            $source.Dispose()
            $target.Save($image.FullName, [Drawing.Imaging.ImageFormat]::Png)
            $target.Dispose()
        } else {
            $source.Dispose()
        }
    }

    Write-Host 'Building PowerPoint deck...' -ForegroundColor Cyan
    $pptx = Join-Path $outDir "$Name.pptx"
    $wasRunning = [bool](Get-Process POWERPNT -ErrorAction SilentlyContinue)
    try { $ppt = New-Object -ComObject PowerPoint.Application } catch { $ppt = $null }
    if (-not $ppt) {
        Write-Host '  PowerPoint not found: skipped the .pptx (slide images are in exports\slides).' -ForegroundColor Yellow
    } else {
        try {
            $deck = $ppt.Presentations.Add(0)       # no window
            $deck.PageSetup.SlideWidth = 960        # 13.333 in
            $deck.PageSetup.SlideHeight = 540       # 7.5 in
            $n = 1
            foreach ($image in Get-ChildItem $slideDir -Filter 'slide-*.png' | Sort-Object Name) {
                $slide = $deck.Slides.Add($n, 12)   # blank layout
                $null = $slide.Shapes.AddPicture($image.FullName, 0, -1, 0, 0, 960, 540)
                $n++
            }
            if (Test-Path $pptx) { Remove-Item $pptx }
            $deck.SaveAs($pptx, 24)                 # .pptx
            $deck.Close()
        } finally {
            if (-not $wasRunning) { $ppt.Quit() }
            [void][Runtime.InteropServices.Marshal]::ReleaseComObject($ppt)
        }
    }
}

Write-Host "Done! Files are in $outDir" -ForegroundColor Green
