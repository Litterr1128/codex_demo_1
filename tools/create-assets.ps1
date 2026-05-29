$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing

$root = Split-Path -Parent $PSScriptRoot
$assetDir = Join-Path $root "assets"
New-Item -ItemType Directory -Force -Path $assetDir | Out-Null

function New-Canvas {
  param([int]$Width, [int]$Height, [string]$Path, [scriptblock]$Paint)
  $bmp = New-Object System.Drawing.Bitmap $Width, $Height
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
  & $Paint $g $Width $Height
  $bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose()
  $bmp.Dispose()
}

function Brush-Linear {
  param($Rect, [string]$From, [string]$To, [single]$Angle = 0)
  New-Object System.Drawing.Drawing2D.LinearGradientBrush $Rect, ([System.Drawing.ColorTranslator]::FromHtml($From)), ([System.Drawing.ColorTranslator]::FromHtml($To)), $Angle
}

function Fill-Rect {
  param($G, [string]$Color, [int]$X, [int]$Y, [int]$W, [int]$H)
  $b = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml($Color))
  $G.FillRectangle($b, $X, $Y, $W, $H)
  $b.Dispose()
}

function Fill-Ellipse {
  param($G, [string]$Color, [int]$X, [int]$Y, [int]$W, [int]$H)
  $b = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml($Color))
  $G.FillEllipse($b, $X, $Y, $W, $H)
  $b.Dispose()
}

function Draw-Columns {
  param($G, [int]$BaseY, [int]$StartX, [int]$Count, [int]$Gap, [string]$Color)
  for ($i = 0; $i -lt $Count; $i++) {
    $x = $StartX + ($i * $Gap)
    Fill-Rect $G $Color $x ($BaseY - 185) 24 185
  }
}

New-Canvas 1600 950 (Join-Path $assetDir "hero-capitol.png") {
  param($g, $w, $h)
  $rect = New-Object System.Drawing.Rectangle 0, 0, $w, $h
  $bg = Brush-Linear $rect "#111923" "#365a65" 35
  $g.FillRectangle($bg, $rect)
  $bg.Dispose()
  Fill-Ellipse $g "#f1b77a" 1180 105 230 230
  Fill-Rect $g "#1b2631" 0 685 $w 265
  Fill-Rect $g "#263849" 160 470 92 340
  Fill-Rect $g "#31485a" 285 390 82 420
  Fill-Rect $g "#233342" 1190 430 92 380
  Fill-Rect $g "#2e4558" 1315 350 78 460
  Fill-Rect $g "#222f3b" 0 790 $w 160
  $domeBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml("#d7c5a3"))
  $g.FillPie($domeBrush, 540, 355, 520, 300, 180, 180)
  $g.FillRectangle($domeBrush, 500, 500, 600, 230)
  $domeBrush.Dispose()
  Draw-Columns $g 730 545 12 45 "#f0dec0"
  Fill-Rect $g "#b89b70" 470 720 660 34
  Fill-Rect $g "#f3dcb6" 665 278 230 98
  Fill-Rect $g "#d1b187" 630 376 300 46
  for ($i = 0; $i -lt 18; $i++) {
    Fill-Rect $g "#f6d58e" (180 + $i * 68) (585 + (($i % 3) * 26)) 32 7
  }
  $road = Brush-Linear (New-Object System.Drawing.Rectangle 0, 760, $w, 190) "#1b2028" "#3d4550" 0
  $g.FillPolygon($road, @(
    [System.Drawing.Point]::new(560,760),
    [System.Drawing.Point]::new(1040,760),
    [System.Drawing.Point]::new(1325,950),
    [System.Drawing.Point]::new(260,950)
  ))
  $road.Dispose()
  Fill-Rect $g "#c9a15d" 790 790 16 120
}

New-Canvas 900 620 (Join-Path $assetDir "diplomacy-table.png") {
  param($g, $w, $h)
  $bg = Brush-Linear (New-Object System.Drawing.Rectangle 0, 0, $w, $h) "#e8e1d7" "#627d8d" 20
  $g.FillRectangle($bg, 0, 0, $w, $h)
  $bg.Dispose()
  Fill-Rect $g "#2c3b49" 0 430 $w 190
  Fill-Ellipse $g "#5b332c" 135 325 640 230
  Fill-Ellipse $g "#8b5a44" 190 350 530 150
  for ($i = 0; $i -lt 7; $i++) {
    $x = 130 + ($i * 105)
    Fill-Ellipse $g "#283542" $x 210 70 70
    Fill-Rect $g "#f6ead7" ($x + 18) 272 34 78
    Fill-Rect $g "#1f4f6f" ($x - 5) 335 80 84
    Fill-Rect $g "#f7f3eb" ($x + 5) 438 70 42
  }
  Fill-Rect $g "#a83232" 86 88 170 12
  Fill-Rect $g "#1f4f6f" 86 112 250 12
  Fill-Rect $g "#50705a" 86 136 210 12
}

New-Canvas 900 620 (Join-Path $assetDir "economy-board.png") {
  param($g, $w, $h)
  $bg = Brush-Linear (New-Object System.Drawing.Rectangle 0, 0, $w, $h) "#172331" "#65727a" 55
  $g.FillRectangle($bg, 0, 0, $w, $h)
  $bg.Dispose()
  Fill-Rect $g "#0f1822" 86 84 620 330
  Fill-Rect $g "#263545" 116 116 560 268
  $penGreen = New-Object System.Drawing.Pen ([System.Drawing.ColorTranslator]::FromHtml("#99c27e"), 8)
  $points = @(
    [System.Drawing.Point]::new(145,320),
    [System.Drawing.Point]::new(245,250),
    [System.Drawing.Point]::new(335,286),
    [System.Drawing.Point]::new(430,190),
    [System.Drawing.Point]::new(560,225),
    [System.Drawing.Point]::new(640,155)
  )
  $g.DrawLines($penGreen, $points)
  $penGreen.Dispose()
  for ($i = 0; $i -lt 8; $i++) {
    Fill-Rect $g "#f2c46d" (145 + $i * 62) (345 - ($i % 4) * 26) 28 (42 + ($i % 4) * 26)
  }
  Fill-Rect $g "#233342" 0 452 $w 168
  Fill-Rect $g "#d6c1a2" 610 290 72 260
  Fill-Rect $g "#f7f3eb" 645 245 42 305
  Fill-Rect $g "#a83232" 735 330 64 220
}

New-Canvas 900 620 (Join-Path $assetDir "climate-briefing.png") {
  param($g, $w, $h)
  $bg = Brush-Linear (New-Object System.Drawing.Rectangle 0, 0, $w, $h) "#d9ece6" "#6a8892" 70
  $g.FillRectangle($bg, 0, 0, $w, $h)
  $bg.Dispose()
  Fill-Rect $g "#1f4f6f" 0 392 $w 228
  Fill-Ellipse $g "#89b795" -80 330 360 120
  Fill-Ellipse $g "#50705a" 620 320 360 140
  Fill-Rect $g "#f7f3eb" 160 115 560 285
  Fill-Rect $g "#d7dce3" 196 158 488 7
  Fill-Rect $g "#d7dce3" 196 202 390 7
  Fill-Rect $g "#d7dce3" 196 246 440 7
  Fill-Rect $g "#a83232" 196 300 130 18
  Fill-Rect $g "#1f4f6f" 342 300 210 18
  Fill-Ellipse $g "#2a3741" 412 345 62 62
  Fill-Rect $g "#263849" 388 405 110 128
  Fill-Rect $g "#f3dcb6" 430 398 28 58
}
