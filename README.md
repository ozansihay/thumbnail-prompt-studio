# Thumbnail Prompt Studio

**YouTube kapağını tahminle değil, nişte şu an neyin tıklandığına bakarak tasarlayan ücretsiz yapay zeka skill'i.**
Hazırlayan: [Ozan Sihay](https://youtube.com/ozansihay) · Claude, Gemini, ChatGPT, Codex ve Antigravity'de çalışır.

[English below](#english)

---

## Ne yapar?

Konunu yazarsın, birkaç tıklamalık soruya cevap verirsin, skill de sana kapak hazırlar:

- **Kendi fotoğrafınla** (yüzün kimlik kilidiyle korunur), **temsili bir kişiyle** ya da **kişisiz** kapaklar.
- **1, 3 ya da 5 kapak.** Birden fazla kapakta her biri farklı bir psikolojik tetikleyiciyi test eder: merak, kaynaklı rakam, mekanizma, nişin patlayan kalıbı, yazısız hikaye. YouTube'un **Test & Compare** özelliğine hazır.
- **Prompt ya da direkt üretim.** Kopyalanabilir İngilizce prompt alırsın (Nano Banana, GPT Image, FLUX, Midjourney, Ideogram...) ya da ortamında bir görsel üretim aracı bağlıysa (MCP veya yerleşik) kapaklar orada üretilip kontrol edilir.
- **Başlık ve kapak yazısı önerisi.** Başlıkla kapak birbirini tekrar etmez, yükü paylaşır.
- **Türkçe karakter koruması** (İ ile I ayrımı, Ş, Ç, Ğ, Ö, Ü), **168x94 px mobil okunurluk**, güvenli alan ve koyu mod kontrolü.

## Nasıl çalışır?

```
1. Konunu yaz            "Yapay zeka ile tek günde uygulama yaptım, gerçek maliyeti"
2. Tur 1 (tek tık)       Başlık · Kapak yazısı · Kişi · Kaç kapak
3. Tur 2 (koşullu)       Yüz ifadesi · Temsili kişi · Prompt mu, burada üretim mi?
4. Niş okuması           O konuda patlayan kapak kalıpları (araç varsa)
5. Plan                  Her kapak için tetikleyici, kapak yazısı, sahne + 3 başlık önerisi
6. Çıktı                 Promptlar ya da üretilmiş ve denetlenmiş kapaklar
```

Acelen varsa konunun sonuna **hızlı** yaz; skill önerilen seçeneklerle ilerler.

### Neden işe yarıyor?

| İlke | Anlamı |
|---|---|
| Önce niş, sonra tasarım | Sabit ev stili yok. Yazı ve renk, o konuda şu an tıklanan kalıplardan seçilir. |
| Renk değil tetikleyici farkı | A/B/C testinde üç kapak üç farklı merak türünü ölçer. |
| Ana kişi sakin, sahne konuşur | Yüz doğal kalır; abartılı tepkiyi arka plandaki karakterler verir. |
| Tek büyük fikir | 1-3 kelime ya da tek rakam, tek kahraman obje, üç renk, bir neon. |
| Dürüst vaat | Test & Compare izlenme süresi payıyla karar verir; tıklatıp hayal kırıklığı yaratan kapak kaybeder. |
| Tek seferlik üretim | Fotoğrafın yalnızca referanstır; kesip yapıştırma yok, ışık sahneyle fiziksel olarak eşleşir. |

## Kurulum

Ayrıntılı adımlar: **[docs/kurulum.md](docs/kurulum.md)**

| Nerede kullanıyorsun? | En kolay yol |
|---|---|
| **Claude (claude.ai, masaüstü, mobil)** | [Releases](../../releases) sayfasından `thumbnail-prompt-studio-ozan-sihay.zip` indir, Claude ayarlarındaki Skills bölümünden yükle. |
| **Claude Code** | `/plugin marketplace add ozansihay/thumbnail-prompt-studio` ve `/plugin install thumbnail-prompt-studio@ozansihay` |
| **Gemini uygulaması (gemini.google.com)** | Ayarlar > Skills > Upload ile zip'teki `SKILL.md`'yi yükle, `references` dosyalarını ekle. |
| **Gemini CLI** | `gemini skills install https://github.com/ozansihay/thumbnail-prompt-studio --path skills/thumbnail-prompt-studio-ozan-sihay` |
| **Google Antigravity** | Skill klasörünü `~/.gemini/config/skills/` (tüm projeler) ya da projede `.agents/skills/` içine kopyala. |
| **OpenAI Codex / ChatGPT masaüstü** | Skill klasörünü `~/.agents/skills/` içine kopyala ya da Codex'te `$skill-installer` ile bu repodan kurdur. |
| **Her yerde (skills CLI)** | `npx skills add ozansihay/thumbnail-prompt-studio` |
| **ChatGPT web, özel GPT, diğer sohbetler** | [portable/PROMPT.md](portable/PROMPT.md) içeriğini talimat alanına yapıştır. |

Kurduktan sonra şunu yazman yeter: **"YouTube kapağı yapalım"** ya da `/thumbnail-prompt-studio-ozan-sihay`.

## Klasör yapısı

```
thumbnail-prompt-studio/
├── skills/thumbnail-prompt-studio-ozan-sihay/   ← asıl skill (Agent Skills standardı)
│   ├── SKILL.md                                 ← akış ve değişmez kurallar
│   ├── brand-kit.md                             ← isteğe bağlı kanal ayarların
│   ├── references/
│   │   ├── interview.md                         ← seçenekli soru bankası
│   │   ├── trigger-directions.md                ← 5 tetikleyici + yazı işleme kütüphanesi
│   │   ├── research.md                          ← niş okuma (vidIQ / web / yedek)
│   │   ├── niche-typography.md                  ← 7 nişlik matris, güvenli alan, yüzsüz arketipler
│   │   ├── prompt-blocks.md                     ← kimlik, ifade, ışık, tipografi blokları
│   │   ├── model-dialects.md                    ← model lehçeleri, ışık reçeteleri, düzeltmeler
│   │   └── generation.md                        ← MCP / yerleşik araçla üretim ve denetim
│   └── scripts/thumbnail_sheet.py               ← 1280x720 teslim + mobil test sayfası
├── portable/PROMPT.md                           ← skill desteklemeyen sohbetler için tek dosya
├── docs/kurulum.md                              ← platform platform kurulum
├── examples/ornek-oturum.md                     ← baştan sona örnek kullanım
└── .claude-plugin/                              ← Claude Code eklenti tanımı
```

## Kendi kanalına uyarlama

`skills/thumbnail-prompt-studio-ozan-sihay/brand-kit.md` dosyasını doldur: kanal dili, sevdiğin ve kaçındığın görünüşler, varsayılan adet ve model. Boş alanlar yok sayılır.

## Sık sorulanlar

**Fotoğrafım nereye gidiyor?** Skill fotoğrafını yalnızca senin seçtiğin görsel modeline referans olarak verir. Prompt modunda fotoğrafı modeline sen yüklersin.

**Hangi model en iyisi?** Yüzlü ve Türkçe yazılı kapakta Nano Banana (Pro) ya da GPT Image. FLUX ve Midjourney için skill yazısız bir B planı da verir.

**Kapakta ünlü kullanabilir miyim?** Hayır. Videoda olmayan gerçek kişilerin yüzleri ve gerçek marka logoları üretilmez.

## Lisans

[CC BY 4.0](LICENSE). Ücretsiz kullan, değiştir, paylaş; Ozan Sihay'ı kaynak olarak belirt.

---

## English

**Thumbnail Prompt Studio** is a free Agent Skill by [Ozan Sihay](https://youtube.com/ozansihay) that designs YouTube thumbnails from what is breaking out in your niche right now.

- Type your topic, answer a few tap-to-choose questions (title, cover text, your photo or not, expression, how many covers, prompt or direct generation).
- Get 1, 3 or 5 thumbnails, each testing a different psychological trigger (curiosity, sourced number, mechanism, niche pattern, text-free story), ready for YouTube **Test & Compare**.
- Receive copy-ready English prompts for Nano Banana, GPT Image, FLUX, Midjourney, Ideogram, or let the agent generate and QC them if an image tool (MCP or built-in) is connected.
- Identity lock for your own face, physical relighting so you never look pasted, diacritic-safe typography, 168x94 px mobile check, safe zones and dark-mode edges.

The skill talks to you in your language and writes prompts in English. Install instructions for Claude, Claude Code, Gemini app, Gemini CLI, Antigravity, Codex and ChatGPT are in [docs/kurulum.md](docs/kurulum.md) (Turkish; commands are universal). For chats without skill support, paste [portable/PROMPT.md](portable/PROMPT.md) into the custom instructions.

License: CC BY 4.0. Credit: Ozan Sihay · [YouTube](https://youtube.com/ozansihay) · [Instagram](https://instagram.com/ozansihay) · [X](https://x.com/ozansihay) · [TikTok](https://tiktok.com/@ozansihay)
