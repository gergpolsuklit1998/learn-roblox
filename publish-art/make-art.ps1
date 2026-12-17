# Draws the store art for "Lava Run" with System.Drawing (Windows PowerShell).
# Run: powershell -ExecutionPolicy Bypass -File publish-art\make-art.ps1
# Edit the three variables below to rename the game or change the wording.
$GameName  = "LAVA RUN"
$Tagline   = "Dodge lava. Grab coins. Beat your time."
$PassLabel = "SPEED"

Add-Type -AssemblyName System.Drawing
$D = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$outDir = $PSScriptRoot

function C($r, $g, $b, $a = 255) { [System.Drawing.Color]::FromArgb($a, $r, $g, $b) }
function P($x, $y, $w, $h) { New-Object System.Drawing.PointF ([single]($x * $w)), ([single]($y * $h)) }
function Poly($g, $brush, $w, $h, $pts) {
	$arr = [System.Drawing.PointF[]]($pts | ForEach-Object { P $_[0] $_[1] $w $h })
	$g.FillPolygon($brush, $arr)
}
function Glow($g, $cx, $cy, $rx, $ry, $center, $edge) {
	$gp = New-Object System.Drawing.Drawing2D.GraphicsPath
	$gp.AddEllipse([single]($cx - $rx), [single]($cy - $ry), [single](2 * $rx), [single](2 * $ry))
	$pg = New-Object System.Drawing.Drawing2D.PathGradientBrush $gp
	$pg.CenterColor = $center
	$pg.SurroundColors = [System.Drawing.Color[]]@($edge)
	$g.FillPath($pg, $gp)
}
function Title($g, $text, $cx, $cy, $em, $maxW, $family, $outline) {
	$sf = New-Object System.Drawing.StringFormat
	$sf.Alignment = 'Center'; $sf.LineAlignment = 'Center'
	$fam = New-Object System.Drawing.FontFamily $family
	do {
		$path = New-Object System.Drawing.Drawing2D.GraphicsPath
		$path.AddString($text, $fam, 0, [single]$em, (New-Object System.Drawing.PointF ([single]$cx), ([single]$cy)), $sf)
		$b = $path.GetBounds()
		if ($b.Width -gt $maxW) { $em = $em * 0.94 }
	} while ($b.Width -gt $maxW)
	$pen = New-Object System.Drawing.Pen (C 35 10 10), ([single]($outline))
	$pen.LineJoin = 'Round'
	$g.DrawPath($pen, $path)
	$fill = New-Object System.Drawing.Drawing2D.LinearGradientBrush $b, (C 255 235 90), (C 255 120 20), 90
	$g.FillPath($fill, $path)
}
function Scene($g, $w, $h) {
	$sky = New-Object System.Drawing.Drawing2D.LinearGradientBrush (P 0 0 $w $h), (P 0 0.85 $w $h), (C 28 10 48), (C 255 120 30)
	$g.FillRectangle($sky, 0, 0, $w, $h)
	Glow $g ($w * 0.5) ($h * 0.40) ($w * 0.55) ($h * 0.55) (C 255 150 40 140) (C 255 150 40 0)
	$dark = New-Object System.Drawing.SolidBrush (C 38 16 34)
	Poly $g $dark $w $h @(@(0, 0.82), @(0.08, 0.58), @(0.17, 0.70), @(0.27, 0.52), @(0.38, 0.82))
	Poly $g $dark $w $h @(@(0.62, 0.82), @(0.74, 0.56), @(0.84, 0.68), @(0.93, 0.54), @(1, 0.70), @(1, 0.82))
	$rock = New-Object System.Drawing.Drawing2D.LinearGradientBrush (P 0 0.35 $w $h), (P 0 0.82 $w $h), (C 70 30 40), (C 25 12 22)
	Poly $g $rock $w $h @(@(0.22, 0.82), @(0.43, 0.38), @(0.57, 0.38), @(0.78, 0.82))
	Glow $g ($w * 0.5) ($h * 0.385) ($w * 0.09) ($h * 0.035) (C 255 240 120) (C 255 110 20 0)
	$lava = New-Object System.Drawing.Drawing2D.LinearGradientBrush (P 0 0.38 $w $h), (P 0 0.85 $w $h), (C 255 220 80), (C 255 70 10)
	Poly $g $lava $w $h @(@(0.47, 0.39), @(0.53, 0.39), @(0.57, 0.60), @(0.62, 0.82), @(0.54, 0.82), @(0.51, 0.62))
	Poly $g $lava $w $h @(@(0.44, 0.42), @(0.46, 0.41), @(0.42, 0.66), @(0.38, 0.82), @(0.34, 0.82), @(0.40, 0.62))
	$ground = New-Object System.Drawing.SolidBrush (C 24 12 20)
	$g.FillRectangle($ground, 0, [single]($h * 0.82), $w, [single]($h * 0.18))
	$river = New-Object System.Drawing.Drawing2D.LinearGradientBrush (P 0 0.82 $w $h), (P 0 1 $w $h), (C 255 200 60), (C 230 50 10)
	Poly $g $river $w $h @(@(0, 0.90), @(0.3, 0.86), @(0.6, 0.90), @(1, 0.86), @(1, 1), @(0, 1))
	$pad = New-Object System.Drawing.SolidBrush (C 170 180 205)
	$padSide = New-Object System.Drawing.SolidBrush (C 95 105 135)
	foreach ($p in @(@(0.10, 0.93, 0.16), @(0.42, 0.915, 0.15), @(0.72, 0.93, 0.17))) {
		$x = $p[0] * $w; $y = $p[1] * $h; $pw = $p[2] * $w; $ph = 0.03 * $h
		$g.FillRectangle($padSide, [single]$x, [single]($y + $ph * 0.5), [single]$pw, [single]($ph * 0.7))
		$g.FillRectangle($pad, [single]$x, [single]$y, [single]$pw, [single]$ph)
	}
	$rnd = New-Object System.Random 7
	for ($i = 0; $i -lt 70; $i++) {
		$s = 2 + $rnd.NextDouble() * ($w / 160)
		$ex = $w * (0.2 + 0.6 * $rnd.NextDouble()); $ey = $h * (0.05 + 0.75 * $rnd.NextDouble())
		$eb = New-Object System.Drawing.SolidBrush (C 255 (150 + $rnd.Next(100)) 50 (120 + $rnd.Next(120)))
		$g.FillEllipse($eb, [single]$ex, [single]$ey, [single]$s, [single]$s)
	}
}
function Coin($g, $x, $y, $r) {
	$g.FillEllipse((New-Object System.Drawing.SolidBrush (C 160 100 10)), [single]($x - $r), [single]($y - $r + $r * 0.12), [single](2 * $r), [single](2 * $r))
	$g.FillEllipse((New-Object System.Drawing.SolidBrush (C 255 215 40)), [single]($x - $r), [single]($y - $r), [single](2 * $r), [single](2 * $r))
	$g.FillEllipse((New-Object System.Drawing.SolidBrush (C 255 240 130)), [single]($x - $r * 0.6), [single]($y - $r * 0.6), [single]($r * 1.2), [single]($r * 1.2))
}
function NewImage($w, $h) {
	$bmp = New-Object System.Drawing.Bitmap $w, $h
	$g = [System.Drawing.Graphics]::FromImage($bmp)
	$g.SmoothingMode = $D
	$g.TextRenderingHint = 'AntiAlias'
	return @($bmp, $g)
}

# icon 512x512
$bmp, $g = NewImage 512 512
Scene $g 512 512
Title $g $GameName 256 118 120 440 "Impact" 10
Coin $g 120 330 18; Coin $g 392 300 14
$bmp.Save((Join-Path $outDir "icon-512x512.png"), [System.Drawing.Imaging.ImageFormat]::Png)

# thumbnail 1920x1080
$bmp, $g = NewImage 1920 1080
Scene $g 1920 1080
Title $g $GameName 960 250 330 1400 "Impact" 22
$sf = New-Object System.Drawing.StringFormat; $sf.Alignment = 'Center'; $sf.LineAlignment = 'Center'
$font = New-Object System.Drawing.Font "Segoe UI Black", 56, ([System.Drawing.FontStyle]::Regular), ([System.Drawing.GraphicsUnit]::Pixel)
$sz = $g.MeasureString($Tagline, $font)
$g.FillRectangle((New-Object System.Drawing.SolidBrush (C 15 5 10 175)), [single](960 - $sz.Width / 2 - 40), [single](450 - $sz.Height / 2 - 14), [single]($sz.Width + 80), [single]($sz.Height + 28))
$g.DrawString($Tagline, $font, (New-Object System.Drawing.SolidBrush (C 20 6 6 200)), 964, 454, $sf)
$g.DrawString($Tagline, $font, (New-Object System.Drawing.SolidBrush (C 255 245 220)), 960, 450, $sf)
Coin $g 300 760 34; Coin $g 1580 720 28; Coin $g 1120 790 24
$bmp.Save((Join-Path $outDir "thumbnail-1920x1080.png"), [System.Drawing.Imaging.ImageFormat]::Png)

# game pass icon 512x512 (important content stays inside the circle)
$bmp, $g = NewImage 512 512
$bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush (P 0 0 512 512), (P 0 1 512 512), (C 60 20 90), (C 255 100 20)
$g.FillRectangle($bg, 0, 0, 512, 512)
Glow $g 256 230 190 190 (C 255 200 60 200) (C 255 120 20 0)
$bolt = New-Object System.Drawing.SolidBrush (C 255 240 90)
$boltEdge = New-Object System.Drawing.Pen (C 120 40 10), 8
$pts = [System.Drawing.PointF[]]@(
	(New-Object System.Drawing.PointF 290, 70), (New-Object System.Drawing.PointF 175, 250),
	(New-Object System.Drawing.PointF 245, 250), (New-Object System.Drawing.PointF 215, 380),
	(New-Object System.Drawing.PointF 345, 195), (New-Object System.Drawing.PointF 272, 195),
	(New-Object System.Drawing.PointF 320, 70))
$g.TranslateTransform(0, -16)
$g.FillPolygon($bolt, $pts)
$g.DrawPolygon($boltEdge, $pts)
$g.ResetTransform()
Title $g $PassLabel 256 420 84 300 "Impact" 8
$bmp.Save((Join-Path $outDir "gamepass-speed-512x512.png"), [System.Drawing.Imaging.ImageFormat]::Png)

# developer product icon "Skip Stage" 512x512 (important content stays inside the circle)
$bmp, $g = NewImage 512 512
$bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush (P 0 0 512 512), (P 0 1 512 512), (C 40 90 120), (C 255 100 20)
$g.FillRectangle($bg, 0, 0, 512, 512)
Glow $g 256 230 190 190 (C 255 200 60 200) (C 255 120 20 0)
$chev = New-Object System.Drawing.SolidBrush (C 255 240 90)
$chevEdge = New-Object System.Drawing.Pen (C 120 40 10), 8
$chevEdge.LineJoin = 'Round'
foreach ($ox in @(-70, 40)) {
	$cp = [System.Drawing.PointF[]]@(
		(New-Object System.Drawing.PointF (170 + $ox), 100), (New-Object System.Drawing.PointF (250 + $ox), 100),
		(New-Object System.Drawing.PointF (340 + $ox), 215), (New-Object System.Drawing.PointF (250 + $ox), 330),
		(New-Object System.Drawing.PointF (170 + $ox), 330), (New-Object System.Drawing.PointF (260 + $ox), 215))
	$g.FillPolygon($chev, $cp)
	$g.DrawPolygon($chevEdge, $cp)
}
Title $g "SKIP" 256 420 84 300 "Impact" 8
$bmp.Save((Join-Path $outDir "product-skip-stage-512x512.png"), [System.Drawing.Imaging.ImageFormat]::Png)

Write-Host "Done:"; Get-ChildItem $outDir -Filter *.png | ForEach-Object { "$($_.Name)  $($_.Length) bytes" }
