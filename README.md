# imzala.net Homebrew Tap

[imzala.net](https://imzala.net) uygulamaları için resmî Homebrew Cask deposu.

## Kurulum (`imzala Masaüstü`)

```bash
brew tap asimokat/tap
brew install --cask --no-quarantine imzala-masaustu
```

> **Not (macOS Gatekeeper):** `imzala Masaüstü` şu anda ad-hoc imzalıdır (Apple Developer ID notarization henüz etkinleştirilmemiştir). `--no-quarantine` bayrağı olmadan kurarsanız ilk açılışta şu komutu çalıştırabilirsiniz:
>
> ```bash
> xattr -dr com.apple.quarantine "/Applications/imzala Masaüstü.app"
> ```

## Güncelleme ve Kaldırma

```bash
brew upgrade --cask --no-quarantine imzala-masaustu
brew uninstall --cask imzala-masaustu
```

## Bağlantılar

- Masaüstü uygulaması: https://imzala.net/masaustu
- Yapay zekâ ve MCP belgeleri: https://imzala.net/yapay-zeka
- Destek: https://imzala.net/yardim (`imza@imzala.net`)
