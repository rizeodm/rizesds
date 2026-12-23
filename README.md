# LGS Deneme Sınavı Sonuç Yayınlama ve Yönetim Portalı

İl, ilçe, okul ve öğrenci bazlı LGS deneme sınavı sonuçlarını yayınlayabileceğiniz, Excel (`.xlsx`) ile toplu sonuç yükleyip **madde/soru analizi** yapabileceğiniz tek dosyalık web uygulaması.

## Paket İçeriği

- **`index.html`**: Öğrenci sonuç sorgulama, renkli cevap kağıdı (doğru yeşil, boş mavi, yanlış kırmızı), rol bazlı yönetici paneli, il/ilçe/okul sıralamaları, soru analizi, veri yönetimi (akademik yıl, il, ilçe, okul, sınav CRUD), Excel yükleme ve Supabase senkronizasyonu.
- **`supabase_schema.sql`**: Supabase veritabanı tablo ve RLS (Row Level Security) politikaları.
- **`README.md`**: Kurulum ve GitHub Pages yayınlama adımları.

## 1. Supabase Kurulumu

1. [supabase.com](https://supabase.com) üzerinden yeni bir proje oluşturun.
2. Sol menüden **SQL Editor** bölümünü açın ve `supabase_schema.sql` dosyasının içeriğini yapıştırıp **Run** butonuna basın.
3. **Project Settings > API** bölümünden şu iki bilgiyi kopyalayın:
   - **Project URL**
   - **anon public key**
4. `index.html` dosyasını bir metin editörüyle açın ve aşağıdaki satırları kendi bilgilerinizle güncelleyin:

```javascript
const SUPABASE_URL = 'https://PROJE_ID.supabase.co';
const SUPABASE_ANON_KEY = 'BURAYA_ANON_PUBLIC_KEY';
```

> Not: Supabase bilgileri girilmeden açıldığında uygulama otomatik olarak tarayıcı hafızasında (`localStorage`) çalışmaya devam eder.

## 2. GitHub Pages ile Yayınlama

1. GitHub'da yeni bir repository (depo) oluşturun.
2. `index.html`, `supabase_schema.sql` ve `README.md` dosyalarını deponun ana dizinine yükleyin.
3. **Settings > Pages** menüsüne gidin.
4. **Source** kısmından `Deploy from a branch`, **Branch** kısmından `main` / `/ (root)` seçip **Save** butonuna tıklayın.
5. Birkaç dakika içinde siteniz `https://KULLANICI_ADINIZ.github.io/REPO_ADINIZ/` adresinde yayına girecektir.

## 3. Varsayılan Yönetici Hesapları

Tüm demo hesapların şifresi **`123456`** şeklindedir:

| Rol | Kullanıcı Adı | Yetki |
| :--- | :--- | :--- |
| Süper Yönetici | `super` | Tüm işlemler (ekleme, düzenleme, silme, Excel yükleme) |
| İl Yöneticisi (Rize) | `il_rize` | Salt okunur (Rize kapsamı) |
| İlçe Yöneticisi (Merkez) | `ilce_merkez` | Salt okunur (Merkez kapsamı) |
| Okul Yöneticisi (193192) | `okul_193192` | Salt okunur (Okul kapsamı) |

## 4. Excel Yükleme Formatı

Yüklenecek `.xlsx` dosyasında iki sayfa bulunmalıdır:
- **`Sayfa1`**: `okul_no`, `okul_kodu`, `sinif`, `sube`, `ad_soyad`, `kitapcik`, `turkce`, `sosyal`, `din`, `ing`, `matematik`, `fen`
- **`CevapAnahtari`**: `kitapcik`, `turkce`, `inkilap`, `din`, `ingilizce`, `matematik`, `fen`