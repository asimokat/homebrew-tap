# imzala Masaüstü için Homebrew deposu

imzala Masaüstü; avukat, arabulucu ve mali müşavirler için yapay zekâ çalışma alanıdır. 11,7 milyon yargı ve
kurul kararında içtihat arar, karar künyelerini arşivden doğrular, dava klasörünü okur ve UYAP `.udf` belge
hazırlar. Bu depo, uygulamanın Mac'te [Homebrew](https://brew.sh) ile tek komutla kurulmasını sağlar.

## Kurulum

```bash
brew install --cask asimokat/tap/imzala-masaustu
```

macOS 13 (Ventura) ve üstü gerekir; Apple Silicon ve Intel desteklenir.

Uygulama henüz Apple noter onaylı değildir. İlk açılışta macOS engellerse **Sistem Ayarları > Gizlilik ve
Güvenlik** bölümünde **Yine de Aç** düğmesine basın ya da aşağıdaki komutu çalıştırın. Komut, macOS'in internetten
inen dosyalara koyduğu uyarı işaretini yalnız bu uygulamadan kaldırır.

```bash
xattr -dr com.apple.quarantine "/Applications/imzala Masaüstü.app"
```

## Güncelleme ve kaldırma

```bash
brew upgrade --cask asimokat/tap/imzala-masaustu
brew uninstall --cask asimokat/tap/imzala-masaustu
```

Yanında ayarları ve yerel verileri de silmek için: `brew uninstall --zap --cask asimokat/tap/imzala-masaustu`

## Ücret, gizlilik ve destek

Her gün 10 yapay zekâ işlemi ücretsizdir. Paketler: https://imzala.net/fiyatlar
Gizlilik: https://imzala.net/gizlilik | Koşullar: https://imzala.net/kosullar
Uygulama sayfası (Windows, macOS, Linux): https://imzala.net/masaustu | Destek: https://imzala.net/yardim, imza@imzala.net

---

# Homebrew tap for imzala Masaüstü (English)

imzala Masaüstü is an AI workspace for Turkish lawyers, mediators and accountants. It searches 11.7 million Turkish
court and regulatory decisions and current legislation, verifies case citations against the archive, reads the case
folder on your computer and drafts UYAP `.udf` documents. The interface is in Turkish.

```bash
brew install --cask asimokat/tap/imzala-masaustu
```

Requires macOS 13 (Ventura) or later, Apple Silicon or Intel. The app is not notarized by Apple yet: if macOS blocks
the first launch, choose **Open Anyway** in **System Settings > Privacy & Security**.

Free tier: 10 AI actions per day. Plans: https://imzala.net/fiyatlar. Privacy: https://imzala.net/gizlilik.
