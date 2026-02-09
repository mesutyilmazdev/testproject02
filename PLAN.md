# Güvenli Kişi Yüz Tanıma Projesi – Planlama

## Senaryo Özeti

- **Güvenli kişi:** `secureHuman/` klasöründeki farklı açılardan çekilmiş fotoğraflarla tanımlanacak.
- **Kamera görüntüsü:** Bu kişi yeşil kutu + "yetkili", diğer herkes kırmızı kutu + "yetkisiz" olarak işaretlenecek.
- **Dağıtım:** Kod GitHub’da tutulacak; kullanıcılar kendi bilgisayarında çalıştırır (Vercel/Netlify bu yerel sürüm için kullanılmaz).
- **Hedef platform:** Windows; kurulum ve çalıştırma adımları Windows için verilmiştir (`run.bat` ile çift tıklama veya komut satırı).

---

## Mimari Seçenekler

### Seçenek A: Yerel Python Uygulaması (Uygulanan – En Basit)

| Özellik | Açıklama |
|--------|----------|
| **Çalışma** | Windows’ta `run.bat` (çift tıklama) veya `python app.py` ile kamera açılır, canlı yüz tanıma yapılır. |
| **Kütüphaneler** | `opencv-python`, `face_recognition` (dlib tabanlı), `numpy`. |
| **Akış** | 1) `secureHuman/` fotoğraflarından yüz encoding’leri alınır. 2) Kameradan gelen her karede yüzler tespit edilir. 3) Her yüz, güvenli kişi encoding’leriyle karşılaştırılır; eşleşme varsa yeşil + "yetkili", yoksa kırmızı + "yetkisiz". |
| **GitHub** | Tüm kod ve `secureHuman/` (veya .gitignore ile sadece kod) repo’ya push edilir. |
| **Vercel/Netlify** | Bu sürüm **doğrudan** Vercel/Netlify’da çalışmaz; kamera ve sürekli Python işlemi sunucuda yok. Yayın: “Kaynak kodu GitHub’da, kullanıcılar kendi bilgisayarında çalıştırır.” |

**Avantaj:** Kurulumu ve kullanımı basit, tek komutla çalışır.  
**Dezavantaj:** Sadece yerel; tarayıcıdan veya uzaktan erişim yok.

---

### Seçenek B: Web Uygulaması (Statik + Tarayıcı)

| Özellik | Açıklama |
|--------|----------|
| **Çalışma** | Tek sayfa: tarayıcıda kamera açılır (HTTPS veya localhost), yüz tespit/tanıma tamamen JavaScript ile (ör. **face-api.js** veya **TensorFlow.js**). |
| **Backend** | Yok; güvenli kişi encoding’leri önceden hesaplanıp JSON olarak repo’ya eklenir veya sayfa açılırken hesaplanır. |
| **GitHub** | Repo’da HTML/JS (ve gerekirse küçük bir build adımı). |
| **Vercel/Netlify** | **Tam uyumlu.** Proje statik site olarak deploy edilir; kamera tarayıcıda çalışır. |

**Avantaj:** Vercel/Netlify’da tek tıkla yayın, cihazlar arası kullanım.  
**Dezavantaj:** Python kullanılmaz; JS kütüphaneleri ve (isteğe bağlı) encoding üretimi için ek iş gerekir.

---

### Seçenek C: Web Frontend + Python API

| Özellik | Açıklama |
|--------|----------|
| **Çalışma** | Frontend (Vercel/Netlify) kamera görüntüsünü alır, kareleri API’ye gönderir. Python API (Flask/FastAPI) yüz tespit + tanıma yapar, “yetkili”/“yetkisiz” döner. |
| **Backend** | Python + OpenCV + face_recognition; **Railway, Render, Fly.io** gibi bir serviste çalıştırılır (Vercel/Netlify Python serverless’ta paket boyutu ve soğuk başlangıç sınırları zorlayıcı olabilir). |
| **GitHub** | İki repo veya monorepo: frontend + backend. |
| **Vercel/Netlify** | Sadece frontend burada; API ayrı host edilir. |

**Avantaj:** Python görüntü işleme kullanılır, arayüz web’de.  
**Dezavantaj:** İki ayrı deploy, CORS ve (gerekirse) rate limit yönetimi.

---

## Önerilen Yol Haritası

1. **Şu an (en basit):** Seçenek A ile yerel Python uygulamasını çalışır hale getir.
2. **GitHub:** Projeyi repo’ya at; README’de kurulum ve çalıştırma adımlarını yaz.
3. **Yayın tercihi:**
   - Sadece “kodu paylaş, herkes kendi PC’sinde çalıştırsın” isteniyorsa: Seçenek A + GitHub yeterli; Vercel/Netlify zorunlu değil.
   - “Canlı site olsun, tarayıcıdan kamera ile çalışsın” isteniyorsa: Seçenek B (statik + face-api.js) Vercel/Netlify ile en uyumlu seçenektir; ileride isteğe bağlı eklenebilir.

---

## Uygulama Detayları (Seçenek A)

- **Girdi:** `secureHuman/` içindeki tüm `.jpeg`/`.jpg` dosyaları.
- **İşlem:** Her fotoğraftan yüz encoding’leri çıkarılıp tek listede birleştirilir; kamera karesindeki her yüz bu listeyle karşılaştırılır (tolerans: örn. 0.5).
- **Çıktı:** Canlı pencerede yeşil kutu + "yetkili" / kırmızı kutu + "yetkisiz"; `q` ile çıkış.
- **Hata durumları:** `secureHuman/` boş veya yüz bulunamazsa uyarı verilir; kamera açılamazsa hata mesajı.

Bu plan, senaryoya ve makul yayın seçeneklerine göre hazırlanmıştır; önce basit yerel uygulama, ardından ihtiyaca göre web sürümü eklenebilir.
