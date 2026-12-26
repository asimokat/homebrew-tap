cask "imzala-masaustu" do
  arch arm: "arm64", intel: "x64"

  version "1.4.31"
  sha256 arm:   "17ca25109e0d0d73ce1a68a456b0411558ea86998a7bfa18ae6487948d115220",
         intel: "6b9988357d93b9e972d7842da0644158156cf9624308816975f372ccae495187"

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
