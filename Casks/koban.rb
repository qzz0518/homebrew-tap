cask "koban" do
  version "0.1.2"
  sha256 "2b8cb3b41b7cfed36b297ee623b1db47ce9e5317818b1bade7734c607e263e81"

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
