successfully downloaded text file (SHA: ca05e874b17ebf329b06e5cdff18457584e8a921)
# Aurora — Gerçek Windows Kurulumu

Tarih: 2026-12-11
Hedef: Windows 11 Pro 10.0.26300+

## 1. Ön koşullar (yapılmadan önce)

- Sistem geri yükleme noktası oluşturun: `SystemPropertiesProtection` → Oluştur
- TranslucentTB kapatın (varsa): Görev Yöneticisi → TranslucentTB → Görevi Sonlandır
- Yönetici PowerShell açın

## 2. Güvenli katman (tek başına Apple hissi verir)

```powershell
# WinDynamicDesktop (duvar kağıdı gündüz-gece)
winget install t1m0thyj.WinDynamicDesktop

# macOS imleç seti
# GitHub Releases indir: ful1e5/apple_cursor → .inf sağ tık → Yükle

# Hot corners (WinXCorners)
# indirmeler/WinXCorners1.3.2.zip çıkart → WinXCorners.exe çalıştır

# Files (Finder benzeri dosya yöneticisi)
winget install files-community.Files
```

## 3. Ana görünüm — PearUI (seçildi)

```powershell
# Tek komut kurulum
winget install PearUI

# Ya da Microsoft Store: "PearUI" ara
```

**Kurulum sonrası:**
- PearUI ayarlarından: Menü çubuğu ↑, Dock ↓, Spotlight Ctrl+K, Control Center sağ üst
- TranslucentTB kapalıysa PearUI saydamlığı düzgün çalışır

## 4. Doğrulama kontrol listesi

- [ ] Sistem geri yükleme noktası alındı
- [ ] TranslucentTB kapatıldı
- [ ] WinDynamicDesktop çalışıyor (gündüz/gece duvar kağıdı değişiyor)
- [ ] macOS imleçleri aktif
- [ ] WinXCorners köşeler çalışıyor (Mission Control, Launchpad, Masaüstü)
- [ ] Files açılıyor ve Finder benzeri sütun görünümü var
- [ ] PearUI menü çubuğu üstte, Dock altta, Spotlight Ctrl+K açılıyor
- [ ] Control Center sağ üstten açılıyor (Wi-Fi, Bluetooth, Parlaklık, Ses, Koyu Mod)
- [ ] Pencere trafik ışıkları (kırmızı/sarı/yeşil) sol üstte
- [ ] Dock büyüyen simgeler, çalışan uygulamalarda alt nokta

## 5. Geri alma

```powershell
# PearUI kaldır
winget uninstall PearUI

# Diğerleri
winget uninstall t1m0thyj.WinDynamicDesktop
winget uninstall files-community.Files
# WinXCorners: Görev Yöneticisi'nden kapat, klasörü sil
# imleç: Aygıt Yöneticisi → İmleçler → Sürücü geri al
# Son çare: Sistem geri yükleme noktasına dön
```

## 6. Çakışma önleme

- Muelle, MyDockFinder, Liquinix, vitrine-shell kurmayın
- RoundedTB, ExplorerPatcher 26300 derlemesinde riskli, kurmayın
- TranslucentTB + PearUI aynı anda çalıştırma

## 7. Sorun giderme

| Sorun | Çözüm |
|---|---|
| PearUI menü çubuğu görünmüyor | Görev Yöneticisi → PearUI yeniden başlat |
| Dock simgeleri büyümüyor | PearUI ayarları → Dock → "Büyütme" aç |
| Spotlight Ctrl+K çalışmıyor | PearUI ayarları → Kısayollar → Ctrl+K ata |
| Duvar kağıdı değişmiyor | WinDynamicDesktop ayarları → Konum/Timezone kontrol et |
| İmleçler değişmedi | Oturumu kapatıp açın veya yeniden başlatın |
