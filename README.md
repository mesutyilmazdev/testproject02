# Güvenli Kişi Yüz Tanıma Uygulaması

Bu proje, `secureHuman/` klasöründeki fotoğraflarla tanımlanan güvenli kişiyi kamera üzerinden tanır: **yetkili** kişi yeşil kutu ve etiketle, diğer yüzler **yetkisiz** olarak kırmızı kutu ve etiketle işaretlenir.

**Hedef platform:** Windows. Kod GitHub'da paylaşılır; her kullanıcı kendi bilgisayarında kurup çalıştırır. Ortaokul öğrencileri için kurulum ve kullanım mümkün olduğunca basit tutulmuştur.

---

## Öğrenciler / Kullanıcılar için (en basit yol)

1. **İlk sefer:** Proje klasöründeki **`Kurulum.bat`** dosyasına **çift tıklayın.** Birkaç dakika bekleyin; "Kurulum tamamlandı!" yazısını görünce bitti demektir.
2. **Programı açmak:** Masaüstündeki **"Guvenli Kisi Tanima"** kısayoluna **çift tıklayın.**
3. **Kapatmak:** Kamera penceresi açıkken klavyede **Q** tuşuna basın.

Daha ayrıntılı adımlar için proje klasöründeki **`KULLANIM.txt`** dosyasına bakın.

---

## Gereksinimler (Windows)

- **Windows 10 / 11**
- **Python 3.8 veya üzeri** – [python.org](https://www.python.org/downloads/) adresinden indirip kurun. Kurulumda **"Add Python to PATH"** seçeneğini işaretleyin. (Sınıfta öğretmen kurmuş olabilir.)
- **Kamera** – Dahili veya USB webcam.

> **Not:** `face_recognition` kütüphanesi `dlib` kullanır. Windows'ta gerekirse **Visual C++ Redistributable** ([Microsoft'tan indir](https://learn.microsoft.com/tr-tr/cpp/windows/latest-supported-vc-redist)) yüklü olmalıdır. Kurulum hatası alırsanız [face_recognition dokümantasyonuna](https://github.com/ageitgey/face_recognition) bakın.

---

## Kurulum ve çalıştırma (detaylı)

### Önerilen: Kurulum.bat + masaüstü kısayolu

1. Projeyi GitHub'dan indirin veya klonlayın (ZIP indirip açın).
2. **`Kurulum.bat`** dosyasına **bir kez** çift tıklayın. Sanal ortam ve bağımlılıklar kurulur, masaüstüne "Guvenli Kisi Tanima" kısayolu eklenir.
3. Sonrasında programı açmak için masaüstündeki **"Guvenli Kisi Tanima"** kısayoluna çift tıklayın (veya proje klasöründeki **`run.bat`** dosyasına çift tıklayın).
4. Çıkmak için kamera penceresi açıkken **`q`** tuşuna basın.

### Alternatif: Sadece run.bat

Kurulumu zaten yaptıysanız, proje klasöründeki **`run.bat`** dosyasına çift tıklayarak da programı çalıştırabilirsiniz. İlk çalıştırmada `run.bat` gerekirse sanal ortam ve bağımlılıkları kendisi oluşturur/yükler.

---

## Kullanım

- **Yeşil kutu + "yetkili"** – `secureHuman/` içindeki fotoğraflarla eşleşen yüz.
- **Kırmızı kutu + "yetkisiz"** – Tanımlanmamış kişi.
- **Çıkış** – Pencere odaktayken **`q`** tuşu.

---

## Klasör Yapısı

| Öğe | Açıklama |
|-----|----------|
| **`Kurulum.bat`** | **İlk sefer çalıştırın.** Kurulumu yapar, masaüstüne "Guvenli Kisi Tanima" kısayolunu ekler. |
| **`run.bat`** | Programı çalıştırır (masaüstü kısayolu da buna bağlıdır). |
| **`ShortcutOlustur.vbs`** | Masaüstü kısayolunu oluşturur (Kurulum.bat tarafından kullanılır). |
| **`KULLANIM.txt`** | Öğrenciler için kısa kullanım talimatı (adım adım). |
| **`DAGITIM_VE_GUVENLIK.txt`** | Öğretmenler için: ZIP e-posta ile göndermeyin, link kullanın; Windows uyarırsa ne yapılır. |
| **`secureHuman/`** | Güvenli (yetkili) kişinin farklı açılardan fotoğrafları (`.jpg`, `.jpeg`, `.png`). En az bir yüz içeren görseller kullanılmalı. |
| **`app.py`** | Ana uygulama. |
| **`requirements.txt`** | Python bağımlılıkları. |
| **`PLAN.md`** | Proje planı ve mimari seçenekleri. |

---

## Dağıtım ve güvenlik (e-posta / antivirus)

- **ZIP'i e-posta ekli göndermeyin.** Gmail ve Outlook, .bat içeren ZIP'leri sıkça "zararlı" sayar ve ek yüklemeyi engeller. **Yapın:** Projeyi **GitHub** (repo linki veya "Download ZIP" linki) veya **Google Drive / OneDrive** ile paylaşın; e-postada yalnızca indirme linkini gönderin.
- **Windows "PC'nizi korudu" derse:** Kullanıcı "Ek bilgi" → "Yine de çalıştır" seçsin. Proje eğitim amaçlı, kaynak kodu açıktır.
- Öğretmenler için ayrıntılı notlar: proje klasöründeki **`DAGITIM_VE_GUVENLIK.txt`** dosyasına bakın.

---

## Windows'ta Olası Sorunlar

- **"Python bulunamadı"** – Kurulum.bat Python yoksa **otomatik kurulum** dener (Windows Paket Yöneticisi / winget). Kurulum bitince **penceresi kapatıp Kurulum.bat'a tekrar çift tıklayın** (yeni pencerede PATH güncellenir). Otomatik kurulum başarısızsa (winget yok veya yetki yok) ekrandaki manuel adımları izleyin; yine kurulumdan sonra pencereyi kapatıp Kurulum.bat'ı tekrar çalıştırın.
- **Kamera açılmıyor** – Başka bir uygulama kamerayı kullanıyor olabilir; kapatıp tekrar deneyin. Farklı kamera için `app.py` içindeki `CAMERA_INDEX` değerini değiştirebilirsiniz (0, 1, 2…).
- **`dlib` / CMake hatası** – Proje Windows için önceden derlenmiş dlib (19.24.8) kullanır; çoğu bilgisayarda CMake gerekmez. Yine de hata alırsanız Kurulum.bat otomatik olarak CMake kurmayı dener; "Pencereyi kapatıp tekrar çalıştırın" mesajına uyun. Otomatik kurulum olmazsa [cmake.org](https://cmake.org/download/) üzerinden CMake indirip "Add CMake to PATH" seçerek kurun, ardından Kurulum.bat'ı tekrar çalıştırın.
- **"'d' / 't' / 'echo' tanınmayan komut"** – .bat dosyalarında satır sonu hatası olabilir. Projeyi yeniden indirin (GitHub "Download ZIP" veya bulut linki) veya ZIP'i Windows'ta açın; `.gitattributes` dosyası .bat dosyalarının CRLF kullanmasını sağlar.

---

## GitHub

- Projeyi bir repoya push edebilirsiniz.
- `secureHuman/` içindeki fotoğrafları da repoya ekleyebilirsiniz (gizlilik politikanıza göre); böylece kullanıcılar klonladıktan sonra önce `Kurulum.bat` ile kurulum yapıp masaüstü kısayolundan çalıştırabilir.

---

## Lisans

Proje eğitim/kişisel kullanım içindir; ihtiyaca göre lisans ekleyebilirsiniz.
