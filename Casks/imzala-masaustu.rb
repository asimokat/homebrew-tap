cask "imzala-masaustu" do
  arch arm: "arm64", intel: "x64"

  version "1.2.12"
  sha256 arm:   "eedce4445084a615b47bbcd11bc37534ad57fb83a11f264aaf44dc684a25f53b",
         intel: "d31b4056531072ebee6cf8259c100760e4c584f4557c76cbff1170b37f00e74a"

  url "https://imzala.net/indir/masaustu/imzala-Masaustu-#{version}-#{arch}.dmg"
  name "imzala Masaüstü"
  desc "Turkish case-law, statute, UYAP/UDF, and accounting AI desktop app"
  homepage "https://imzala.net/masaustu"

  livecheck do
    url "https://imzala.net/indir/masaustu/latest-mac.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "imzala Masaüstü.app"

  zap trash: [
    "~/Library/Application Support/imzala-masaustu",
    "~/Library/Caches/imzala-masaustu",
    "~/Library/Preferences/net.imzala.masaustu.plist",
    "~/Library/Saved Application State/net.imzala.masaustu.savedState",
  ]

  caveats <<~EOS
    imzala Masaüstü #{version} şu anda ad-hoc imzalıdır (Apple Developer ID notarization
    henüz etkinleştirilmemiştir). İlk açılışta macOS Gatekeeper uyarısı görürseniz
    kurulumu `--no-quarantine` ile yapabilir veya şu komutu çalıştırabilirsiniz:

      xattr -dr com.apple.quarantine "/Applications/imzala Masaüstü.app"
  EOS
end
