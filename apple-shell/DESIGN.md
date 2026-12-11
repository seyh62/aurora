successfully downloaded text file (SHA: 5c1b29a8e8f28c02bd029af4e18386774df92fdd)
# Aurora: Apple görünümlü Windows

Tarih: 2026-12-11
Sahibi: patron

## Amaç

Windows 11 kullanıcısına macOS'un sakin, camlı ve sade masaüstü dilini getirmek. Tamamlanan iş, tarayıcı tabanlı bir Aurora kabuğu ile başlayan gerçek Windows katmanıdır.

## Hedefler

- Apple tipi üst menü çubuğu, Spotlight araması, Launchpad, Control Center ve cam Dock.
- Pencerelerde kırmızı/sarı/yeşil düğmeler, sürükleme, büyütme ve küçültme.
- Gerçek Windows'ta tek bir kabuk katmanı, çakışma yaratmayan ek katmanlar.
- Tamamen geri alınabilir kurulum.

## Kapsam dışı

- macOS'un birebir kopyası. Apple'in görsel dilini ve davranış düzenini ilham alır, Apple markasını veya varlıklarını kullanmaz.
- Windows'un alt sistem değiştirme. Gerçek kabuk, Windows 11 üzerinde çalışan açık kaynak yazılımdır.
- Birden fazla kabuk aracının birlikte kurulumu.

## Yöntem seçenekleri

1. PearUI ile tam kabuk. Üst menü, Dock, Spotlight ve Control Center birlikte gelir, geri alınabilir.
2. Muelle ile yalnızca cam Dock. Daha hafif, ancak Apple hissi eksik kalır.
3. Yalnızca temizlik katmanları (duvar kağıdı, imleç, köşe, dosya yöneticisi). En güvenli, en zayıf etki.

Seçim: PearUI. Tam Apple hissi veren tek geri alınabilir seçenek. Muelle alternatifi çakışma riski nedeniyle kurulmayacak.

## Tasarım sözleşmesi

- Ana görev: uygulamaya hızlı ulaşmak ve pencere yönetimini sezgisel tutmak.
- Birincil eylem: Spotlight araması (Ctrl+K).
- Durumlar: açık, küçültülmüş, boş, hata, uygulama çalışıyor.
- Duyarlılık: 320px'te menü ve Dock sadeleşir, 768px'te yarı sayfa, 1024px üstünde tam yerleşim.
- Reddedilen desenler: macOS kopyası birebir, aşırı yuvarlak kartlar, yoğun gölgeler, Windows Aero taklidi.

## Uygulama parçaları

- `index.html`: tek dosya kabuk, yerel CSS ve JS.
- Gerçek kurulum: PearUI + macOS imleç paketi. WinXCorners ve WinDynamicDesktop isteğe bağlı, çakışma riski düşük ama ilk adımda kurulmaz.

## Doğrulama

- Tarayıcıda 320, 768, 1024, 1440 genişliklerinde kontrol.
- Klavye: Ctrl+K, Escape, Enter, ok tuşları.
- Konsol hatası olmamalı.
- Gerçek kurulumdan önce sistem geri yükleme noktası.
