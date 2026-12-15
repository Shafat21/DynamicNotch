# Microsoft Store listing images from the real screenshots in docs/screenshots.
# Run from the repo root:  powershell -ExecutionPolicy Bypass -File store\make-images.ps1
# Output: store\images\ (screenshots 1920x1080, box art 1080x1080, poster art 720x1080)
Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$shots = Join-Path $root 'docs\screenshots'
$out = Join-Path $PSScriptRoot 'images'
New-Item -ItemType Directory -Force $out | Out-Null

function New-Canvas([int]$w, [int]$h) {
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = 'AntiAlias'; $g.InterpolationMode = 'HighQualityBicubic'; $g.TextRenderingHint = 'AntiAliasGridFit'
  $rect = New-Object System.Drawing.Rectangle 0, 0, $w, $h
  $bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush $rect, ([System.Drawing.Color]::FromArgb(255, 5, 6, 14)), ([System.Drawing.Color]::FromArgb(255, 28, 24, 58)), 90
  $g.FillRectangle($bg, $rect)
  # soft blue glow behind the content, like the website hero
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $path.AddEllipse([int](-$w * 0.1), [int]($h * 0.25), [int]($w * 1.2), [int]($h * 1.1))
  $glow = New-Object System.Drawing.Drawing2D.PathGradientBrush $path
  $glow.CenterColor = [System.Drawing.Color]::FromArgb(110, 45, 91, 255)
  $glow.SurroundColors = @([System.Drawing.Color]::FromArgb(0, 45, 91, 255))
  $g.FillPath($glow, $path)
  return @($bmp, $g)
}

function Draw-Centered($g, [string]$text, [float]$size, [string]$style, $color, [int]$w, [int]$y) {
  $font = New-Object System.Drawing.Font 'Segoe UI', $size, ([System.Drawing.FontStyle]::$style), ([System.Drawing.GraphicsUnit]::Pixel)
  $fmt = New-Object System.Drawing.StringFormat; $fmt.Alignment = 'Center'
  $box = New-Object System.Drawing.RectangleF 0, $y, $w, ($size * 1.6)
  $g.DrawString($text, $font, (New-Object System.Drawing.SolidBrush $color), $box, $fmt)
}

# headline, subline, screenshot(s) stacked under it
$slides = @(
  @{ n = '01-home'; t = 'Your desktop, one hover away'; s = 'A pill at the top of your screen opens into a dashboard'; img = @('home.png') },
  @{ n = '02-agents'; t = 'A companion for your coding agents'; s = 'Claude Code, Codex, Gemini CLI, Cursor and Copilot CLI sessions at a glance'; img = @('agents-pal.png') },
  @{ n = '03-prompt'; t = 'Answer agent prompts from the island'; s = 'Allow or deny tool calls without switching to the terminal'; img = @('prompt-permission.png') },
  @{ n = '04-music'; t = 'Music with synced lyrics'; s = 'Album art, seek bar and playback controls'; img = @('music.png') },
  @{ n = '05-calendar'; t = "Today's agenda, one click to join"; s = 'Windows Calendar accounts and iCal links in one list'; img = @('calendar.png') },
  @{ n = '06-dictation'; t = 'Offline voice dictation'; s = 'Hold Ctrl+Win, speak, release: the text lands in any app'; img = @('dictation.png') },
  @{ n = '07-reminders'; t = 'Reminders and live toasts'; s = 'Snooze or finish right from the island'; img = @('reminder.png', 'toast-charging.png') },
  @{ n = '08-appearance'; t = 'Make it yours'; s = 'Themes, accent colour, shape, size and a compact notch layout'; img = @('settings-appearance.png') }
)

# image drawn into a rounded rectangle (antialiased edges, unlike SetClip)
function Draw-Rounded($g, $im, [float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
  $p = New-Object System.Drawing.Drawing2D.GraphicsPath
  $p.AddArc($x, $y, 2 * $r, 2 * $r, 180, 90); $p.AddArc($x + $w - 2 * $r, $y, 2 * $r, 2 * $r, 270, 90)
  $p.AddArc($x + $w - 2 * $r, $y + $h - 2 * $r, 2 * $r, 2 * $r, 0, 90); $p.AddArc($x, $y + $h - 2 * $r, 2 * $r, 2 * $r, 90, 90); $p.CloseFigure()
  $tb = New-Object System.Drawing.TextureBrush $im
  $tb.TranslateTransform($x, $y); $tb.ScaleTransform($w / $im.Width, $h / $im.Height)
  $g.FillPath($tb, $p)
  $g.DrawPath((New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(40, 255, 255, 255)), 1.5), $p)
}

$CW = 1920; $CH = 1080
foreach ($sl in $slides) {
  $bmp, $g = New-Canvas $CW $CH
  Draw-Centered $g $sl.t 64 'Bold' ([System.Drawing.Color]::White) $CW 70
  Draw-Centered $g $sl.s 30 'Regular' ([System.Drawing.Color]::FromArgb(255, 170, 178, 204)) $CW 170
  $imgs = $sl.img | ForEach-Object { [System.Drawing.Image]::FromFile((Join-Path $shots $_)) }
  $gap = 40; $areaTop = 270; $areaH = $CH - $areaTop - 60; $maxW = 1720
  # one scale for the stack so it fits the area
  $sumH = ($imgs | ForEach-Object { $_.Height } | Measure-Object -Sum).Sum
  $widest = ($imgs | ForEach-Object { $_.Width } | Measure-Object -Maximum).Maximum
  $k = [Math]::Min([Math]::Min($maxW / $widest, ($areaH - $gap * ($imgs.Count - 1)) / $sumH), 1.6)
  $y = $areaTop + ($areaH - ($sumH * $k + $gap * ($imgs.Count - 1))) / 2
  foreach ($im in $imgs) {
    $w = $im.Width * $k; $h = $im.Height * $k
    Draw-Rounded $g $im (($CW - $w) / 2) $y $w $h 24
    $y += $h + $gap
    $im.Dispose()
  }
  $bmp.Save((Join-Path $out "screenshot-$($sl.n).png"), [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose()
}

$icon = [System.Drawing.Image]::FromFile((Join-Path $root 'src-tauri\icons\icon.png'))
# 1:1 box art
$bmp, $g = New-Canvas 1080 1080
$g.DrawImage($icon, 284, 200, 512, 512)
Draw-Centered $g 'Dynamic Notch Island' 76 'Bold' ([System.Drawing.Color]::White) 1080 760
$bmp.Save((Join-Path $out 'boxart-1080x1080.png'), [System.Drawing.Imaging.ImageFormat]::Png); $g.Dispose(); $bmp.Dispose()
# 2:3 poster art
$bmp, $g = New-Canvas 720 1080
$g.DrawImage($icon, 104, 260, 512, 512)
Draw-Centered $g 'Dynamic Notch' 64 'Bold' ([System.Drawing.Color]::White) 720 800
Draw-Centered $g 'Island' 64 'Bold' ([System.Drawing.Color]::White) 720 880
$bmp.Save((Join-Path $out 'poster-720x1080.png'), [System.Drawing.Imaging.ImageFormat]::Png); $g.Dispose(); $bmp.Dispose()
$icon.Dispose()
Get-ChildItem $out | Select-Object Name, Length
