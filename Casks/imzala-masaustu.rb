cask "imzala-masaustu" do
  arch arm: "arm64", intel: "x64"

  version "1.4.36"
  sha256 arm:   "2c918275e0f724a0ffb146a0ac99bcc2d8746c5d0ff349bf8e725a1de23abcaa",
         intel: "f64d8aa079a071cad00b94cc50b061011804e16d9f42bb3fb8223d30a6b6c1d7"

  url "https://imzala.net/indir/masaustu/imzala-Masaustu-#{version}-#{arch}.dmg"
  name "imzala Masaüstü"
  desc "AI workspace for Turkish case law, legislation and UYAP documents"
  homepage "https://imzala.net/masaustu"

  livecheck do
    url "https://imzala.net/indir/masaustu/latest-mac.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :ventura

  app "imzala Masaüstü.app"

  zap trash: [
    "~/Library/Application Support/imzala-masaustu",
    "~/Library/Caches/imzala-masaustu",
    "~/Library/Preferences/net.imzala.masaustu.plist",
    "~/Library/Saved Application State/net.imzala.masaustu.savedState",
  ]

  caveats <<~EOS
    imzala Masaüstü henüz Apple noter onaylı değildir. İlk açılışta macOS engellerse
    Sistem Ayarları > Gizlilik ve Güvenlik bölümünde "Yine de Aç" düğmesine basın ya da:

      xattr -dr com.apple.quarantine "#{appdir}/imzala Masaüstü.app"

    imzala Masaüstü is not notarized by Apple yet. If macOS blocks the first launch, open
    System Settings > Privacy & Security and choose "Open Anyway", or run the command above.
  EOS
end
