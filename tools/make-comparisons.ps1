# Gera imagens de comparacao (antes/depois) lado a lado para o pack.
# Uso:
#   .\make-comparisons.ps1 -SourceDir "C:\caminho\das\prints" -OutDir ".\docs\screenshots"

param(
    [Parameter(Mandatory = $true)][string]$SourceDir,
    [string]$OutDir = ".\docs\screenshots"
)

Add-Type -AssemblyName System.Drawing

$pairs = @(
    @{ File = "Sem a textura 1.png";   Label = "ORIGINAL";      Title = "Ben 10: Alien Force - Level 1 (docks)";       Out = "01-gameplay-docks.png" }
    @{ File = "Com a textura 1.png";   Label = "HD PACK";       Title = "Ben 10: Alien Force - Level 1 (docks)";       Out = "01-gameplay-docks.png" }
    @{ File = "sem 2.png";             Label = "ORIGINAL";      Title = "Ben 10: Alien Force - Level 1 (carnival)";    Out = "02-gameplay-carnival.png" }
    @{ File = "com 2.png";             Label = "HD PACK";       Title = "Ben 10: Alien Force - Level 1 (carnival)";    Out = "02-gameplay-carnival.png" }
    @{ File = "menu botes ps sem.png"; Label = "PLAYSTATION (DEFAULT)"; Title = "Control Layout - button variants"; Out = "03-control-layout-buttons.png" }
    @{ File = "menu botoes xbox novo.png"; Label = "XBOX 3D (OPTIONAL)"; Title = "Control Layout - button variants"; Out = "03-control-layout-buttons.png" }
    @{ File = "meno sem ps.png";       Label = "PLAYSTATION (DEFAULT)";   Title = "Pause Menu - button prompts";                 Out = "04-pause-menu-buttons.png" }
    @{ File = "menu com xbox.png";     Label = "XBOX (OPTIONAL)";          Title = "Pause Menu - button prompts";                 Out = "04-pause-menu-buttons.png" }
    @{ File = "fase 2 sem.png";        Label = "ORIGINAL";      Title = "Ben 10: Alien Force - Level 2 (canyon)";      Out = "05-gameplay-level-2-canyon.png" }
    @{ File = "fase 2 com.png";        Label = "HD PACK";       Title = "Ben 10: Alien Force - Level 2 (canyon)";      Out = "05-gameplay-level-2-canyon.png" }
    @{ File = "fase 2 2 sem.png";      Label = "ORIGINAL";      Title = "Ben 10: Alien Force - Level 2 (base)";        Out = "06-gameplay-level-2-base.png" }
    @{ File = "fase 2 2 com.png";      Label = "HD PACK";       Title = "Ben 10: Alien Force - Level 2 (base)";        Out = "06-gameplay-level-2-base.png" }
)

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$pad = 24
$gap = 16
$titleH = 58
$labelH = 42

$cBefore = [System.Drawing.Color]::FromArgb(224, 108, 108)
$cAfter = [System.Drawing.Color]::FromArgb(108, 208, 138)
$cBorder = [System.Drawing.Color]::FromArgb(58, 58, 62)

for ($i = 0; $i -lt $pairs.Count; $i += 2) {
    $left = $pairs[$i]
    $right = $pairs[$i + 1]

    $leftPath = Join-Path $SourceDir $left.File
    $rightPath = Join-Path $SourceDir $right.File
    if (-not (Test-Path $leftPath)) { Write-Warning "faltando: $leftPath"; continue }
    if (-not (Test-Path $rightPath)) { Write-Warning "faltando: $rightPath"; continue }

    $imgL = [System.Drawing.Image]::FromFile($leftPath)
    $imgR = [System.Drawing.Image]::FromFile($rightPath)

    $w = $imgL.Width
    $h = $imgL.Height
    $canvasW = $pad * 2 + $w * 2 + $gap
    $canvasH = $pad * 2 + $titleH + $labelH + $h

    $bmp = New-Object System.Drawing.Bitmap($canvasW, $canvasH)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

    $g.Clear([System.Drawing.Color]::FromArgb(20, 20, 22))

    $titleFont = New-Object System.Drawing.Font("Segoe UI", 19, [System.Drawing.FontStyle]::Bold)
    $labelFont = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)

    # titulo centralizado
    $sz = $g.MeasureString($left.Title, $titleFont)
    $g.DrawString($left.Title, $titleFont, [System.Drawing.Brushes]::White, ($canvasW - $sz.Width) / 2, $pad)

    $imgY = $pad + $titleH + $labelH
    $xLeft = $pad
    $xRight = $pad + $w + $gap

    # rotulos
    $cLeft = if ($left.Label -eq "ORIGINAL") { $cBefore } else { [System.Drawing.Color]::FromArgb(160, 160, 170) }
    $cRight = if ($right.Label -eq "HD PACK") { $cAfter } else { [System.Drawing.Color]::FromArgb(120, 200, 255) }
    $brushL = New-Object System.Drawing.SolidBrush($cLeft)
    $brushR = New-Object System.Drawing.SolidBrush($cRight)

    $szL = $g.MeasureString($left.Label, $labelFont)
    $g.DrawString($left.Label, $labelFont, $brushL, $xLeft + ($w - $szL.Width) / 2, $pad + $titleH + 8)

    $szR = $g.MeasureString($right.Label, $labelFont)
    $g.DrawString($right.Label, $labelFont, $brushR, $xRight + ($w - $szR.Width) / 2, $pad + $titleH + 8)

    # imagens + borda
    $g.DrawImage($imgL, $xLeft, $imgY, $w, $h)
    $g.DrawImage($imgR, $xRight, $imgY, $w, $h)

    $pen = New-Object System.Drawing.Pen($cBorder, 1)
    $g.DrawRectangle($pen, $xLeft, $imgY, $w - 1, $h - 1)
    $g.DrawRectangle($pen, $xRight, $imgY, $w - 1, $h - 1)

    $outPath = Join-Path $OutDir $left.Out
    $bmp.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)

    $pen.Dispose(); $brushL.Dispose(); $brushR.Dispose()
    $titleFont.Dispose(); $labelFont.Dispose()
    $g.Dispose(); $bmp.Dispose(); $imgL.Dispose(); $imgR.Dispose()

    Write-Host "gerado: $outPath"
}
