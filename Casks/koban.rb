cask "koban" do
  version "0.1.1"
  sha256 "684cfe18340b88da035c29218f8a1d19e41fe808217077f3bcbdcf331faf6c03"

  url "https://github.com/qzz0518/Koban/releases/download/v#{version}/Koban-#{version}.dmg"
  name "Koban"
  desc "Menu bar ticker for stocks, forex and crypto with a currency converter"
  homepage "https://github.com/qzz0518/Koban"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Koban.app"

  zap trash: "~/Library/Containers/dev.koban.Koban"
end
