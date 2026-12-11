successfully downloaded text file (SHA: dd8d3b1e0152060a2a383d13e08b85354f1eeb6e)
# Kur-GuvenliKatman.ps1
# Apple hissi veren "guvenli katman": macOS imleci, duvar kagidi, hot corner, (opsiyonel) widgetlar.
# KABUK (PearUI / Muelle) BURADA KURULMAZ. Kabuk secimi patrona ait, patron onaylayana kadar dokunma.
# Kullanim:
#   powershell -ExecutionPolicy Bypass -File .\Kur-GuvenliKatman.ps1            # onizle (degisiklik yapmaz)
#   powershell -ExecutionPolicy Bypass -File .\Kur-GuvenliKatman.ps1 -Mod Uygula
param(
    [ValidateSet("Onizle", "Uygula")]
    [string]$Mod = "Onizle"
)

$root = "C:/Users/Makine/OpenBot/Shared/glassmode"
$ind  = "$root/indirmeler"
$haz  = "$root/hazir"
$log  = "$root/uygulama-log.txt"

Write-Host "=== Guvenli katman - $Mod ==="

# 1) Arsivleri cikar (Uygula'da da yapar; Onizle'de de zararsiz, dosya kopyalamaktir)
Expand-Archive -Path "$ind/macOS-White-Windows.zip"  -DestinationPath "$haz/macOS-White-Windows" -Force
Expand-Archive -Path "$ind/WinXCorners1.3.2.zip"      -DestinationPath "$haz/WinXCorners"        -Force
Write-Host "[1/4] Arsivler cikarildi -> $haz"

# 2) macOS imleci: once mevcut kabu registry yedege alinir, sonra kurulur
$imlecDir = "$haz/macOS-White-Windows/macOS-White-Regular-Windows"
$inf      = "$imlecDir/install.inf"
if (Test-Path $inf) {
    if ($Mod -eq "Uygula") {
        $yedek = "$haz/cursors-yedek.reg"
        & reg.exe export "HKCU\Control Panel\Cursors" $yedek /y | Out-Null
        & "$env:SystemRoot\System32\InfDefaultInstall.exe" $inf
        # SmartScreen/imza uyarisi cikabilir -> "yine de kur" sec. Sorun olursa: install.inf'e sag tik -> Kur.
        "[$(Get-Date -Format HH:mm:ss)] imlec kuruldu, yedek: $yedek" | Out-File $log -Append
        Write-Host "[2/4] macOS imleci kuruldu (yedek: cursors-yedek.reg)"
    } else {
        Write-Host "[2/4] Onizle: imlec '$inf' kurulacak (reg yedegi alinacak)"
    }
} else {
    Write-Host "[2/4] HATA: install.inf bulunamadi: $inf"
}

# 3) WinXCorners hot corner: acilista calissin (tasinabilir, kaldirmak = klasoru silmek)
$wcExe = "$haz/WinXCorners/WinXCorners.exe"
if (Test-Path $wcExe) {
    if ($Mod -eq "Uygula") {
        $ws = New-Object -ComObject WScript.Shell
        $lnk = $ws.CreateShortcut("$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup\WinXCorners.lnk")
        $lnk.TargetPath = $wcExe
        $lnk.WorkingDirectory = "$haz/WinXCorners"
        $lnk.Save()
        if (-not (Get-Process WinXCorners -ErrorAction SilentlyContinue)) {
            Start-Process $wcExe
        }
        "[$(Get-Date -Format HH:mm:ss)] WinXCorners acilisa eklendi" | Out-File $log -Append
        Write-Host "[3/4] WinXCorners calisiyor (acilista acilir ayari)"
    } else {
        Write-Host "[3/4] Onizle: WinXCorners acilisa eklenecek + calistirilacak: $wcExe"
    }
} else {
    Write-Host "[3/4] HATA: WinXCorners.exe bulunamadi: $wcExe"
}

# 4) Duvar kagidi (yerelde uretilen macOS tarzi gradients). Eski ka... yolu kaydedilir.
$kagit = "$haz/duvar-kagidi/macos-gunbatimi.png"
if (Test-Path $kagit) {
    if ($Mod -eq "Uygula") {
        $eski = (Get-ItemProperty "HKCU:\Control Panel\Desktop" -Name WallPaper -ErrorAction SilentlyContinue).WallPaper
        $eski | Out-File "$root/eski-duvar-kagidi.txt"
        Add-Type -TypeDefinition @'
using System.Runtime.InteropServices;
public class WP {
    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
}
'@
        # SPI_SETDESKWALLPAPER=20, SPIF_UPDATEINIFILE|SPIF_SENDCHANGE=3
        [void][WP]::SystemParametersInfo(20, 0, $kagit, 3)
        "[$(Get-Date -Format HH:mm:ss)] duvar kagidi degistirildi: $kagit (eski: $eski)" | Out-File $log -Append
        Write-Host "[4/4] Duvar kagidi degistirildi (eski kayit: eski-duvar-kagidi.txt)"
    } else {
        Write-Host "[4/4] Onizle: duvar kagidi '$kagit' yapilacak"
    }
} else {
    Write-Host "[4/4] HATA: duvar kagidi yok: $kagit (olustur: Generate-DuvarKagidi.ps1)"
}

if ($Mod -eq "Uygula") {
    Write-Host "Bitti. Not: kabuk secimi patrona ait. RoundedTB ve alt seviye araclar bu derlemede (26300) denenmemis."
} else {
    Write-Host "Onizle tamam. Uygulamak icin: -Mod Uygula (patron onayi gerekir)"
}
