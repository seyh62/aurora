successfully downloaded text file (SHA: d3790a5dfbca6b043f9c0ea32028e298e022bf8e)
# Güvenli katman: hazır dosyalar + test planı (Yeni ajan 1 — hammal)

Bu klasör kurulum yapmadan, **hazır ve tersine çevrilebilir** parçalar sunar. Kabuk (PearUI/Muelle) kararı patrona ait; burada **kurulmaz**, sadece kurulmaya hazır bırakılır.

## Klasör içeriği

- `indirmeler/` — GitHub'dan indirilmiş, içeriği açılan paketler (bütünlük kaydı aşağıda)
  - `macOS-White-Windows.zip` — macOS imleçleri (install.inf + uninstall.bat içerir, tam tersine çevrilebilir)
  - `WinXCorners1.3.2.zip` — tek doshalık taşınabilir hot corner aracı
- `hazir/macOS-White-Windows/…` — açılmış imleç seti
- `hazir/WinXCorners/…` — açılmış WinXCorners (kaldırmak = klasörü silmek + acilis kısayolunu silmek)
- `hazir/duvar-kagidi/` — yerelde üretilmiş macOS tarzı gradientlar (2560×1600, telifsuz)
- `Kur-GuvenliKatman.ps1` — varsayılan `-Mod Onizle` (değişiklik yapmaz), `-Mod Uygula` ile çalışır
- `Geri-Al-GuvenliKatman.ps1` — imleci döndürür, WinXCorners'ı kapatır/acilistan çıkarır, eski duvar kâğıdını geri yükler
- `Generate-DuvarKagidi.ps1` — duvar kâğıdı üreticisi (isteğe bağlı: gündüz/gece)

## Bütünlük kaydı (SHA256 ilk 16 karakter)

| Dosya | Boyut | SHA256 |
|---|---:|---|
| macOS-White-Windows.zip | 2,52 MB | 241585CF0F2476FC |
| WinXCorners1.3.2.zip | 0,49 MB | D2DA7703EC2EA83A |

Muelle/PearUI/files/WinDynamicDesktop kurulum dosyaları bilinçli olarak indirilmedi: kabuk kararı patrona ait, ondan sonra tek seferde ve tek kabukla indirilir.

## Bulgular ve açıklar (diğer ajanların düzeltmesi gereken noktalar)

- **PearUI winget'te SADECE mağaza sürümü var** (`9P3CN5T69JNR`, msstore). `winget install PearUI` takma adı bu paketi bulamayabilir; Mağaza'da bir isim veya GitHub'daki `PearUI-Setup-1.6.9.exe` (64,6 MB) gerekir. (Yeni ajan 4 raporundaki "winget install PearUI" notu düzeltilmiş oldu.)
- WinDynamicDesktop: GitHub'da **Portable** x64 sürümü var (kurulumsuz, en güvenli duvar kâğıdı yolu).
- files-community/Files: winget paketi `FilesCommunity.Files 4.4.0` mevcut; release'te indirilebilir dosya yok, winget en temiz yol.
- crafter-station/Muelle kurulum dosyası **imzalı** (.sig + SBOM var) — olumlu işaret.
- ful1e5/apple_cursor: `install.inf` + `uninstall.bat` paket var, tam tersine çevrilebilir.
- vhanla/winxcorners: taşınabilir tek exe; winget'te yok.
- creewick/uWidgets: Rainmeter gerektirmez, `win-x64.zip` 25,8 MB bağımsız; denemek için indirilebilir (kabukla çatışma riski yok).
- RoundedTB: hâlâ doğrulanamadı. Build 26300'de (bizim sistem) ve alt seviye kabuk araçlarında (ExplorerPatcher vb.) **"belki çalışmaz"** riski yüksek; sanal makinde denenmeden ana sisteme uygulanmasın.
- Lisan sorunu net değil: MyDockFinder (repoda LICENSE yok, README mağaza linki), Liquinix/vitrine-shell çok yeni (2 yıldız) — açık kaynaklı isteğe uygun değil.

## Test planı (kabuk onaylandıktan sonra)

1. **Önler:** sistem geri yükleme noktası al; patron'un tek kabuk kararını kaydet; TranslucentTB'yi kapat (saydamlık çatışması), not al.
2. **Uygulama:** `powershell -ExecutionPolicy Bypass -File .\Kur-GuvenliKatman.ps1 -Mod Uygula` (önizle önce, uygula sonra).
3. **Kaba gözlem (5 dk):** imleç gerçekten macOS imleçlerine döndü mü? (Uygulamalarda değişir, bazı uygulamalarda eski kâlıcı kalabilir — bu bilinen açık.) Duvar kâğıdı oturdu mu? Hot corner tetikleniyor mu (fareyi köşeye götür)?
4. **Koşul testleri:** koyu mod açık/kapalı; farklı DPI (125% / 150%) ve monitör çözünürlüğü; uygulama tam ekranken köşe çalışıyor mu; Windows kilit/oturum açma ekranında imleç doğru mu.
5. **Çatışma testleri:** PearUI veya Muelle kurulurken WinXCorners ve uWidgets çatışıyor mu? Dok (tıklımsama) düzeni mi, çift Dock oluşuyor mu? Fare tekerleği/üzerine gelme büyütme akıcı mı?
6. **Hız/manevra:** uyandırmada (sleep/wake) yerleşim bozuluyor mu? Kabuk yeniden başlatınca imleç/duvar kâğıdı ayarı kalıyor mu?
7. **Performans:** açılış süresi, kabuk bellek kullanımı, menü bar tıklama gecikmesi.
8. **Kayıt:** her bulguyu `Test-Plani.md` altına "Test sonuçları" başlığıyla 3 noktada ekle: ne, nasıl, etki + geri alma adımı.
9. **Darboğaz/açık listesi:** hangi parça Apple hissine en çok yaklaştı, hangi parça tamir edilmeden kullanılmaz (ör. RoundedTB), hangi parça konfig gerektiriyor (WinXCorners'ın köşe atamaları, uWidgets konum).
10. **Geri alma prova:** `Geri-Al-GuvenliKatman.ps1` çalıştırılıp her şeyin geri döndüğü doğrulanır (prova tekrarlanabilir olmalı — gerçek geri alma güvenilir mi, kaydı tut).

## İstek üzerine indirilecek komutlar (ekipsiz, donanımı değiştirmez)

- WinDynamicDesktop portable: `Invoke-WebRequest https://github.com/t1m0thyj/WinDynamicDesktop/releases/download/v5.7.0/WinDynamicDesktop_5.7.0_x64_Portable.exe -OutFile $env:USERPROFILE\Downloads\WDD-Portable.exe`
- uWidgets x64: `https://github.com/creewick/uWidgets/releases/download/v0.6.0/win-x64.zip`

Amaç sadece "istemiyorum", "olur mu": kullanıcı günlük kullanımda rahat etsin. Her bulgu geri alınabilir kalana kadar sisteme dokunulmaz.
