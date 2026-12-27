cask "imzala-masaustu" do
  arch arm: "arm64", intel: "x64"

  version "1.4.35"
  sha256 arm:   "9d0c53db714e5d5dec400d86af5037f4421aab96cdcb227c196dc9a84e6ff3c3",
         intel: "741054876f9e6e91a550b02a131a96b191a07989bbf4f8835c6e7c8d16f3912a"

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
