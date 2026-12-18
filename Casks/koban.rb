cask "koban" do
  version "0.1.6"
  sha256 "e97e6359a8700155679f9e0c86c4895cca231767a2f06da9c5ccfd4159ac1f4a"

  url "https://github.com/qzz0518/Koban/releases/download/v#{version}/Koban-#{version}.dmg"
  name "Koban"
  desc "Menu bar ticker for stocks, forex and crypto with a currency converter"
  homepage "https://github.com/qzz0518/Koban"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Koban.app"

  zap trash: "~/Library/Containers/dev.koban.Koban"
end
