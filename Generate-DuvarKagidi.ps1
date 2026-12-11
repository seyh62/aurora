successfully downloaded text file (SHA: 90df93fc2e96e22a0017736f0cd755b8ae08ae9d)
# Generate-DuvarKagidi.ps1
# macOS tarzi basit gradient duvar kagitlari uretir (yerel, ag yok, telifsuz - kendimizin uretimine).
param(
    [int]$W = 2560,
    [int]$H = 1600,
    [string]$Cikti = "C:/Users/Makine/OpenBot/Shared/glassmode/hazir/duvar-kagidi"
)
Add-Type -AssemblyName System.Drawing

function Yeni-Gradient([string]$ad, [System.Drawing.Color]$ust, [System.Drawing.Color]$alt) {
    $bmp = New-Object System.Drawing.Bitmap($W, $H)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush((New-Object System.Drawing.Point(0,0)), (New-Object System.Drawing.Point(0,$H)), $ust, $alt)
    $g.FillRectangle($brush, 0, 0, $W, $H)
    # yumusak isik lekesi (yarı saydam elips)
    $rand = New-Object System.Random(7)
    for ($i = 0; $i -lt 6; $i++) {
        $size = [int]($W / 2) + $rand.Next([int]($W/4))
        $x = $rand.Next(-$size/2, $W)
        $y = $rand.Next(-$size/2, $H)
        $alpha = 12 + $rand.Next(18)
        $c = [System.Drawing.Color]::FromArgb($alpha, [System.Drawing.Color]::White)
        $b = New-Object System.Drawing.SolidBrush($c)
        $g.FillEllipse($b, $x, $y, $size, $size)
        $b.Dispose()
    }
    $brush.Dispose()
    $g.Dispose()
    $path = Join-Path $Cikti $ad
    $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
    return $path
}

New-Item -ItemType Directory -Force -Path $Cikti | Out-Null
$p1 = Yeni-Gradient "macos-gunbatimi.png" ([System.Drawing.Color]::FromArgb(255, 148, 95))  ([System.Drawing.Color]::FromArgb(86, 43, 122))
$p2 = Yeni-Gradient "macos-gece.png"     ([System.Drawing.Color]::FromArgb(28, 38, 74))      ([System.Drawing.Color]::FromArgb(10, 12, 28))
$p3 = Yeni-Gradient "macos-gunduz.png"   ([System.Drawing.Color]::FromArgb(112, 178, 232))   ([System.Drawing.Color]::FromArgb(36, 82, 140))
"uretildi: $p1"; "uretildi: $p2"; "uretildi: $p3"
