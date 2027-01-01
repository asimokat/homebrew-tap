cask "imzala-masaustu" do
  arch arm: "arm64", intel: "x64"

  version "1.4.40"
  sha256 arm:   "bfd0027f9a54971740dcbaab101191d2f98c557cb4f1fd3daff378d47db48b51",
         intel: "f35e3934a2371993ab6070afa7c751b04ea8dbc471e2d21e7c0c2e27100a1d52"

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
