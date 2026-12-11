successfully downloaded text file (SHA: 20959033db63adebb3ebf4af122438470838ab91)
# Geri-Al-GuvenliKatman.ps1
# Guvenli katmani geri alir: macOS imleci cikar, WinXCorners kapatir/acilistan kaldirir, eski duvar kagitini dondurur.
# Kullanim:
#   powershell -ExecutionPolicy Bypass -File .\Geri-Al-GuvenliKatman.ps1
$root = "C:/Users/Makine/OpenBot/Shared/glassmode"
$haz  = "$root/hazir"
$log  = "$root/uygulama-log.txt"

Write-Host "=== Guvenli katman GERI AL ==="

# 1) Imleci eski haline dondur (once paketteki uninstall, olmazsa reg yedegi)
$imlecDir = "$haz/macOS-White-Windows/macOS-White-Regular-Windows"
$yapildi  = $false
if (Test-Path "$imlecDir/uninstall.bat") {
    Start-Process -FilePath "$imlecDir/uninstall.bat" -Wait -WindowStyle Hidden
    $yapildi = $true
    Write-Host "[1/3] macOS imleci kaldirildi (paket uninstall.bat)"
}
if (-not $yapildi -and (Test-Path "$haz/cursors-yedek.reg")) {
    & reg.exe import "$haz/cursors-yedek.reg"
    $yapildi = $true
    Write-Host "[1/3] Imlec registry yedeginden donduruldu"
}
if (-not $yapildi) {
    # buna kalmadiysa imlec kurulmamis olabilir
    Write-Host "[1/3] Geri alinacak imlec izi yok (muhtemelen kurulmamisti)"
}

# 2) WinXCorners: sureci kapat, acilis baglantisini sil
Get-Process WinXCorners -ErrorAction SilentlyContinue | Stop-Process -Force
$lnk = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup\WinXCorners.lnk"
if (Test-Path $lnk) { Remove-Item $lnk -Force; Write-Host "[2/3] WinXCorners acilistan kaldirildi" }
else { Write-Host "[2/3] WinXCorners acilis baglantisi yok" }

# 3) Eski duvar kagitini dondur
$eskiDosya = "$root/eski-duvar-kagidi.txt"
if (Test-Path $eskiDosya) {
    $eski = (Get-Content $eskiDosya -Raw).Trim()
    if ($eski -and (Test-Path $eski)) {
        Add-Type -TypeDefinition @'
using System.Runtime.InteropServices;
public class WP2 {
    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
}
'@
        [void][WP2]::SystemParametersInfo(20, 0, $eski, 3)
        Write-Host "[3/3] Eski duvar kagidi geri yuklendi: $eski"
    } else {
        Write-Host "[3/3] Kayitli eski ka... bulunamadi: '$eski' - Windows ayarlarindan kendin sec"
    }
} else {
    Write-Host "[3/3] Eski duvar kagidi kaydi yok (kurulum yapilmamis olabilir)"
}
"[$(Get-Date -Format HH:mm:ss)] geri al calistirildi" | Out-File $log -Append
Write-Host "Geri al bitti."
