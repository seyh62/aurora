successfully downloaded text file (SHA: cae0cc9b14fe4aca500c4d37482f4adf48be22c2)
# Aurora

Windows 11 üzerinde macOS'un camlı, sade masaüstü deneyimini sunan tarayıcı tabanlı kabuk demosu ve geri alınabilir güvenli Windows kurulum katmanı.

## İçerik

- `apple-shell/index.html` — Tek dosyalık etkileşimli tarayıcı kabuğu (Spotlight `Ctrl+K`, Dock, Kontrol Merkezi, Launchpad, pencereler)
- `apple-shell/DESIGN.md` — Tasarım sözleşmesi ve kapsam kararları
- `apple-shell/INSTALL.md` — Gerçek Windows 11 kurulum ve geri alma rehberi (PearUI + WinDynamicDesktop + macOS imleçleri + Files)
- `Kur-GuvenliKatman.ps1` — Güvenli katmanı önizleme (`-Mod Onizle`) veya uygulama (`-Mod Uygula`) betiği
- `Geri-Al-GuvenliKatman.ps1` — İmleç, WinXCorners ve duvar kâğıdı değişikliklerini geri alan betik
- `Generate-DuvarKagidi.ps1` — Yerelde macOS tarzı degrade duvar kâğıdı üreten PowerShell betiği
- `Test-Plani.md` — Sürüm notları, paket bütünlük özeti ve test planı

## Hızlı Başlangıç

1. **Tarayıcı demosu:** `apple-shell/index.html` dosyasını herhangi bir modern tarayıcıda açın.
2. **Güvenli katman önizleme:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\Kur-GuvenliKatman.ps1
   ```
3. **Geri alma:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\Geri-Al-GuvenliKatman.ps1
   ```
