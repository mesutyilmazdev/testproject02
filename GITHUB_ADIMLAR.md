# Projeyi GitHub'a Yükleme Adımları

Bu dosya, projeyi ilk kez GitHub'a yüklerken izlenecek adımları özetler.

---

## 1. GitHub'da yeni depo oluşturma

1. Tarayıcıda **https://github.com** adresine gidin ve giriş yapın.
2. Sağ üstte **"+"** → **"New repository"** seçin.
3. **Repository name:** Örn. `guvenli-kisi-tanima` veya `project-01`.
4. **Description:** (İsteğe bağlı) "Güvenli kişi yüz tanıma - Windows uygulaması".
5. **Public** seçin.
6. **"Add a README file"**, **".gitignore"**, **"License"** eklemeyin (projede zaten var).
7. **"Create repository"** ile oluşturun.

---

## 2. Projeyi GitHub'a gönderme (ilk kez)

Proje klasöründe **Terminal** veya **CMD** açın; aşağıdaki komutları sırayla çalıştırın.

**GitHub kullanıcı adınız** ve **repo adınız** ile değiştirin: `KULLANICI_ADI` ve `REPO_ADI`.

```bash
cd /Users/nemroot/cursorr/project-01

# GitHub'daki repo adresini ekle (HTTPS)
git remote add origin https://github.com/KULLANICI_ADI/REPO_ADI.git

# Ana dal adı (GitHub'da varsayılan: main)
git branch -M main

# İlk push
git push -u origin main
```

**Örnek:** Kullanıcı adınız `ahmet`, repo adı `guvenli-kisi-tanima` ise:

```bash
git remote add origin https://github.com/ahmet/guvenli-kisi-tanima.git
git branch -M main
git push -u origin main
```

- İlk `git push` sırasında GitHub kullanıcı adı ve şifre (veya **Personal Access Token**) istenebilir. Şifre yerine token kullanmanız önerilir: GitHub → Settings → Developer settings → Personal access tokens.

---

## 3. Sonraki güncellemeler

Kodda değişiklik yaptıktan sonra:

```bash
cd /Users/nemroot/cursorr/project-01

git add .
git status
git commit -m "Kisa aciklama: ne degisti"
git push
```

---

## 4. Projeyi paylaşma

- **Repo linki:** `https://github.com/KULLANICI_ADI/REPO_ADI`
- **ZIP indirme:** Repo sayfasında **"Code"** → **"Download ZIP"** — bu linki e-postada veya mesajla paylaşabilirsiniz (ZIP'i ek olarak göndermeyin; sadece linki paylaşın).

---

Bu adımları tamamladıktan sonra proje GitHub'da yayında olacaktır.
