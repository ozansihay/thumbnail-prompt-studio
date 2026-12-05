# Kurulum

Thumbnail Prompt Studio, açık **Agent Skills** standardında yazıldı: bir klasör ve içinde `SKILL.md`. Aynı klasör Claude, Gemini, Antigravity, Codex ve ChatGPT masaüstünde çalışır. Skill klasörü:

```
skills/thumbnail-prompt-studio-ozan-sihay/
```

Hazır zip için [Releases](../../releases) sayfasına bak ya da kendin üret:

```bash
bash build_release.sh
# dist/thumbnail-prompt-studio-ozan-sihay.zip
```

---

## Claude (claude.ai, masaüstü ve mobil uygulama)

1. `thumbnail-prompt-studio-ozan-sihay.zip` dosyasını indir.
2. Claude'da ayarlardaki **Skills** bölümünü aç, zip'i yükle.
3. Yeni sohbette "YouTube kapağı yapalım" yaz.

Görsel üretim bağlantın varsa (örneğin Higgsfield, fal, Ideogram, Canva, Adobe gibi bir bağlayıcı), skill kapakları sohbetin içinde üretip kontrol etmeyi teklif eder. Yoksa prompt verir.

## Claude Code

Eklenti olarak:
```
/plugin marketplace add ozansihay/thumbnail-prompt-studio
/plugin install thumbnail-prompt-studio@ozansihay
```

Ya da elle:
```bash
git clone https://github.com/ozansihay/thumbnail-prompt-studio
cp -r thumbnail-prompt-studio/skills/thumbnail-prompt-studio-ozan-sihay ~/.claude/skills/
```

## Gemini uygulaması (gemini.google.com)

Gemini'de Gem'lerin yerini skill'ler aldı.
1. Zip'i aç.
2. gemini.google.com > Ayarlar > **Skills** > **Upload** ile `SKILL.md` dosyasını yükle.
3. Skill'e dosya ekleme adımında `references` klasöründeki `.md` dosyalarını ve `brand-kit.md`'yi ekle.
4. Sohbette `/thumbnail-prompt-studio-ozan-sihay` yaz ya da "YouTube kapağı yapalım" de.

Gemini uygulaması Nano Banana ile görseli kendisi üretebilir; skill "Burada üret" seçeneğini sunar. Kendi yüzünü kullanacaksan fotoğraflarını sohbete ekle.

## Gemini CLI

```bash
gemini skills install https://github.com/ozansihay/thumbnail-prompt-studio --path skills/thumbnail-prompt-studio-ozan-sihay
```
Sadece bir proje için: komutun sonuna `--scope workspace` ekle. Gemini CLI skill'i ilk kullanımda etkinleştirmek için onay ister.

## Google Antigravity

Tüm projelerde kullanmak için:
```bash
mkdir -p ~/.gemini/config/skills
cp -r skills/thumbnail-prompt-studio-ozan-sihay ~/.gemini/config/skills/
```
Tek bir projede kullanmak için klasörü projenin `.agents/skills/` dizinine kopyala. Antigravity'de `/thumbnail-prompt-studio-ozan-sihay` ile de çağırabilirsin.

## OpenAI Codex ve ChatGPT masaüstü

```bash
mkdir -p ~/.agents/skills
cp -r skills/thumbnail-prompt-studio-ozan-sihay ~/.agents/skills/
```
Tek proje için klasörü projenin `.agents/skills/` dizinine koy. Alternatif: Codex'te `$skill-installer` yazıp bu reponun adresini vererek kurdurabilirsin. Kurduktan sonra `$thumbnail-prompt-studio-ozan-sihay` ile çağır ya da sadece isteğini yaz.

## Her ajanda tek komut (skills CLI)

```bash
npx skills add ozansihay/thumbnail-prompt-studio
```
Bilgisayarındaki ajanları algılar ve skill'i doğru klasörlere kurar.

## ChatGPT web, özel GPT ve skill desteklemeyen sohbetler

[portable/PROMPT.md](../portable/PROMPT.md) tek dosyalık sürümdür (8.000 karakterin altında).
- **Özel GPT:** İçeriği "Instructions" alanına yapıştır; istersen `references` dosyalarını "Knowledge" olarak yükle.
- **ChatGPT Projeleri:** Proje talimatlarına yapıştır.
- **Diğer sohbetler:** Sohbetin başına yapıştır, ardından konunu yaz.

---

## Doğru kurulduğunu nasıl anlarım?

"YouTube kapağı yapalım" yazdığında skill önce **videonun konusunu** sorar. Doğrudan prompt yazmaya başlıyorsa skill yüklenmemiştir; adı açıkça yazarak çağır.

## Kapak teslim betiği (isteğe bağlı)

Kod çalıştırabilen ortamlarda (Claude, Claude Code, Codex, Antigravity, Gemini CLI) skill bu betiği kullanır. Elle de çalıştırabilirsin:

```bash
pip install pillow
python skills/thumbnail-prompt-studio-ozan-sihay/scripts/thumbnail_sheet.py a.png b.png c.png \
  --labels "A Merak" "B Rakam" "C Mekanizma" --out teslim --safe
```
Çıktı: her kapağın 1280x720 JPEG'i ve koyu mod zemininde 168x94 mobil önizlemeli `genel_bakis.png`.
