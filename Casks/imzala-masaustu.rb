cask "imzala-masaustu" do
  arch arm: "arm64", intel: "x64"

  version "1.4.44"
  sha256 arm:   "30bed08d689a8384436ed03d88a74893281142cb3680d5445773ebdd6af846b3",
         intel: "9778760ab47e8fb245141b229d997db0f1ce44fe6a5068e1ce210da668af6f3b"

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
