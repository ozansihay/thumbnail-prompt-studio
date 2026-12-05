# Örnek Oturum

Ortam: soru aracı olan bir sohbet, görsel üretim aracı bağlı değil (prompt modu).

---

**Kullanıcı:** YouTube kapağı yapalım.

**Skill:** Videonun konusunu bir iki cümleyle yaz. Ne anlatıyorsun, izleyici sonunda ne öğreniyor ya da ne görüyor? Acelen varsa sonuna **hızlı** yaz.

**Kullanıcı:** Yapay zeka ile hiç kod bilmeden tek günde bir mobil uygulama yaptım ve App Store'a yükledim. Toplam maliyeti 0 TL.

**Skill (Tur 1, tıklanabilir):**
- Başlık: **Bana 3 başlık öner (Önerilen)** / Başlığım hazır
- Kapak yazısı: **Sen öner (Önerilen)** / Kendi yazımı vereceğim / Yazısız olsun
- Kişi: **Kendi fotoğrafımı kullanacağım** / Temsili bir kişi / Kişi olmasın / Karışık (test için)
- Adet: **3 kapak, Test & Compare (Önerilen)** / 1 ana kapak / 5 kapak, tam set

**Kullanıcı:** Öner · Sen öner · Kendi fotoğrafım · 3 kapak

**Skill (Tur 2):**
- İfade: **Meraklı, bilmiş, ağız kapalı (Önerilen)** / Fotoğraftaki ifadem aynen kalsın / Gerçekçi şaşkınlık / Ciddi, uyarıcı
- Çıktı: **Nano Banana (Gemini) (Önerilen)** / GPT Image (ChatGPT) / FLUX, Midjourney, diğer / Her modelde çalışsın

Fotoğraflarını ekle: 3-5 fotoğraf (biri tam önden, biri 3/4 açıdan, eşit ışıkta).

**Kullanıcı:** Meraklı · Nano Banana · [3 fotoğraf]

**Skill (niş okuması):** "Kod bilmeden uygulama" nişinde öne çıkan kapaklar üç kalıpta toplanıyor: dev bir telefon ekranında tek parlak buton, büyük "0" ya da maliyet rakamı, karanlık zeminde tek neon kelime. Kalabalık arayüz ekran görüntüleri ise geride kalıyor. Bunu üç farklı tetikleyiciye çeviriyorum.

| # | Tetikleyici | Kapak yazısı | Sahne |
|---|---|---|---|
| A | Merak | 24 SAAT? | Gece masası, kahve, tek lamba; telefonda yayınlanma bildirimi parlıyor, sen ekrana bilmiş bakıyorsun, arkada iki arkadaşın şaşkın. |
| B | Kaynaklı rakam | 0 ₺ | Ekstrüde 3D "0 ₺", yanında küçük kırmızı şerit "TOPLAM"; sen önde, kameraya sakin bakış. |
| C | Mekanizma | TEK TUŞ | Dev logosuz telefon, ekranda tek parlak yeşil "YAYINLA" butonu; elin çenende. |

Başlık önerileri:
1. Kod Bilmeden Mobil Uygulama Yaptım (App Store'da Yayında)
2. Yapay Zekaya Bir Gün Verdim: Uygulamam Artık App Store'da
3. Hiç Kod Yazmadan Uygulama Yapmak Gerçekten Mümkün mü?

- Başlık: **1 (Önerilen)** / 2 / 3
- Plan: **Bu planla devam (Önerilen)** / Kapak yazılarını değiştir / Sahneleri değiştir

**Kullanıcı:** 1 · Devam

**Skill (çıktı, kısaltılmış):**

**A · Merak · "24 SAAT?"** · Başlıkla eşleşme: başlık "ne yaptım"ı söyler, kapak "ne kadar sürede"yi sorar.
```
High-CTR cinematic YouTube thumbnail, 16:9 widescreen, photorealistic, one single finished image designed to read instantly at 168x94 px on a phone and stay crisp on a 4K TV.

REFERENCE ROLES: Image 1 = primary and sole identity anchor for the real person. Image 2 = 3/4 angle of the same person. Image 3 = additional likeness reference.

IDENTITY (most important): render the exact same real person shown in Image 1, regenerated faithfully, never pasted. ...
...
TYPOGRAPHY: giant ultra-condensed heavy sans-serif capitals in neon yellow (#FFE600) spanning the upper background BEHIND the people; heads overlap only the lower 15% of the letters, exact text "24 SAAT?". Exact spelling 2-4 space S-A-A-T followed by a question mark. This text appears exactly once.
...
```
Ayar: Gemini'de fotoğrafları Image 1, 2, 3 sırasıyla ekle, oran 16:9.

**B · Kaynaklı rakam · "0 ₺"** ...
**C · Mekanizma · "TEK TUŞ"** ...

Test & Compare: A, B ve C'yi birlikte yarıştır; üçü farklı merak türünü ölçüyor.
Dürüstlük notu: "0 ₺" yalnızca videoda gerçekten ücretsiz araçlar kullanıldıysa geçerli; Apple geliştirici hesabı ücreti varsa B'yi "GERÇEK MALİYET" gibi bir yazıyla değiştir.

Denetim listesi: yüz, ışık birleşimi, yazım, 168x94 testi, güvenli alan, eller ve logolar.

---
Thumbnail Prompt Studio, Ozan Sihay tarafından hazırlandı. YouTube: youtube.com/ozansihay | Instagram: instagram.com/ozansihay | X: x.com/ozansihay | TikTok: tiktok.com/@ozansihay
