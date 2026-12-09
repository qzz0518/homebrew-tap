cask "koban" do
  version "0.1.0"
  sha256 "327c10c9b0fa7be5c4398c2c3ce1962e6e67fd3d9666de00b402f483664e5102"

  url "https://github.com/qzz0518/Koban/releases/download/v#{version}/Koban-#{version}.dmg"
  name "Koban"
  desc "Menu bar ticker for stocks, forex and crypto with a currency converter"
  homepage "https://github.com/qzz0518/Koban"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Koban.app"

  zap trash: "~/Library/Containers/dev.koban.Koban"
end
